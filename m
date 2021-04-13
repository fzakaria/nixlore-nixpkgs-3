From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Tue, 13 Apr 2021 12:31:12 +0000
Message-ID: <84446.c818697891@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-818697891
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I say it will break existing configuration it's because originally the module options are:

```
services.wordpress = {
   my-site = { ... };
   ...
};
```

With theses changes the interface is now:

```
services.wordpress = {
   webserver = "httpd";
   sites = {
      my-site = { ... };
      ...
   };
};
```
