From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify-server: 2.0.15 -> 2.0.16
Date: Sun, 10 May 2020 20:15:24 +0000
Message-ID: <87537.rc422694352@nixpkgs.nixlore.dev>
In-Reply-To: <87537.patch.f4718f4e6bd1@nixpkgs.nixlore.dev>
References: <87537@nixpkgs.nixlore.dev> <87537.patch.f4718f4e6bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87537#discussion_r422694352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
> @@ -38,6 +38,10 @@ buildGoModule rec {
>      cp -r ${ui}/libexec/gotify-ui/deps/gotify-ui/build ui/build && packr
>    '';
>  
> +  passthru = {
> +    updateScript = ./update.sh;

Works as expected with:

```
nix-shell maintainers/scripts/update.nix --argstr package gotify-server
```
