From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termius: init at 5.10.1
Date: Fri, 03 Jan 2020 19:30:53 +0000
Message-ID: <76891.rc362932394@nixpkgs.nixlore.dev>
In-Reply-To: <76891.patch.93330aa8fe29@nixpkgs.nixlore.dev>
References: <76891@nixpkgs.nixlore.dev> <76891.patch.93330aa8fe29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76891#discussion_r362932394
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "termius";
> +  version = "5.2.3";
> +
> +  src = fetchurl {
> +    # Sadly, versioned URLs are not a thing here.
> +    url = "https://www.termius.com/download/linux/Termius.deb";

Proper URL: ```https://deb.termius.com/pool/main/t/termius-app/termius-app_5.2.3_amd64.deb```
For reference: ```wget -qO- https://deb.termius.com/dists/squeeze/main/binary-amd64/Packages```
