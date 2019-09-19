From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cri-o service to modules
Date: Thu, 19 Sep 2019 12:59:41 +0000
Message-ID: <68153.rc326159685@nixpkgs.nixlore.dev>
In-Reply-To: <68153.rc326138594@nixpkgs.nixlore.dev>
References: <68153@nixpkgs.nixlore.dev> <68153.rc326138594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68153#discussion_r326159685
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -0,0 +1,109 @@
> [...]
> +      documentation = [ "https://github.com/cri-o/cri-o" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Type = "notify";
> +        ExecStart = "${pkgs.cri-o}/bin/crio";
> +        ExecReload = "/bin/kill -s HUP $MAINPID";
> +        Environment= "PATH=/run/current-system/sw/bin:$PATH";

You can use
```
       systemd.services.<name>.path
           Packages added to the service's PATH environment variable. Both the bin and sbin subdirectories of each package are added.

           Type: unspecified

           Default: [ ]

```
for that.

e.g.
```
systemd.services.crio = {
  path = [ pkgs.conmon pkgs.runc ];
};
```
