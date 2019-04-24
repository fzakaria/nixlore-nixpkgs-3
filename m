From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nginx configuration test fails during nixos-rebuild switch when you have an existing virtualhost and add a new one
Date: Wed, 24 Apr 2019 22:15:00 +0000
Message-ID: <60180.c486448100@nixpkgs.nixlore.dev>
In-Reply-To: <60180@nixpkgs.nixlore.dev>
References: <60180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60180#issuecomment-486448100
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the bug is as follows:

Nginx has a `wants` on `acme-certificates.target` and `acme-selfsigned-certificates.target` through:

```
          servicesAttr = listToAttrs services;
          injectServiceDep = {
            after = [ "acme-selfsigned-certificates.target" ];
            wants = [ "acme-selfsigned-certificates.target" "acme-certificates.target" ];
          };
        in
          servicesAttr //
          (if config.services.nginx.enable then { nginx = injectServiceDep; } else {}) //
          (if config.services.lighttpd.enable then { lighttpd = injectServiceDep; } else {});

```
Now,  if you deploy a single `virtualHost` (and subsequently start `nginx` and before that `acme-selfsigned-certificates.target`) then everything goes well. `fullchain.pem` is generated _before_ `nginx` is started after a restart.

However, once you deploy the second `virtualHost` in the next `nixos-rebuild switch`, `selfsign-certificate.target` is already in the **active** state.  Thus, `nginx`'s `Wants` directives are already met, and `nginx` restart immediatelly, before `fullchain.pem` is even generated.



## Proposed fix

Using a `target` here is not good enough, as a `.target` is only activated once for the first `virtualHost` deploy and and remains in **active** state afterwards and then causes any subsequent deploys of other `virtualHosts` to fail.

Instead, we should create a `.path` unit for each certificate, and let `nginx/httpd` depend on the existence of each certificate individually https://www.freedesktop.org/software/systemd/man/systemd.path.html



So:

```
systemd.services.nginx.wants = [ "acme-a.example.com.path" "acme-b.example.com.path" ]
```

Where

```
systemd.paths."acme-a.example.com".pathConfig = {
  PathExists = "/var/lib/acme/a.example.com/fullchain.pem";
};
systemd.paths."acme-b.example.com".pathConfig = {
  PathExists = "/var/lib/acme/b.example.com/fullchain.pem";
};
```

This way, `nginx` will always wait for the corresponding cert to show up. not only on first deploy
