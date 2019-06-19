From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Wed, 19 Jun 2019 09:00:31 +0000
Message-ID: <63420.rc295192111@nixpkgs.nixlore.dev>
In-Reply-To: <63420.r251562553@nixpkgs.nixlore.dev>
References: <63420@nixpkgs.nixlore.dev> <63420.r251562553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420#discussion_r295192111
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  buildInputs = deps;
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  unpackPhase = "dpkg-deb -x $src .";
> +
> +  runtimeDependencies = [systemd.lib libnotify];

```suggestion
  runtimeDependencies = [ systemd.lib libnotify ];
```
