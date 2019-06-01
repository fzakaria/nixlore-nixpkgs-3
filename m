From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: support plugins, add octoprint-plugin
Date: Sat, 01 Jun 2019 10:02:53 +0000
Message-ID: <59159.rc289599801@nixpkgs.nixlore.dev>
In-Reply-To: <59159.patch.f29609060a1e@nixpkgs.nixlore.dev>
References: <59159@nixpkgs.nixlore.dev> <59159.patch.f29609060a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59159#discussion_r289599801
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/plugins.nix b/pkgs/applications/misc/cura/plugins.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +      propagatedBuildInputs = with python3Packages; [
> +        netifaces
> +      ];
> +
> +      meta = with stdenv.lib; {
> +        description = "Enables printing directly to OctoPrint and monitoring the process";
> +        homepage = https://github.com/fieldOfView/Cura-OctoPrintPlugin;

```suggestion
        homepage = "https://github.com/fieldOfView/Cura-OctoPrintPlugin";
```

URLs should be quoted now: https://github.com/NixOS/rfcs/pull/45
