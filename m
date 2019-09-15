From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wacomtablet kcm
Date: Sun, 15 Sep 2019 12:27:07 +0000
Message-ID: <68836.rc324460329@nixpkgs.nixlore.dev>
In-Reply-To: <68836.rc324459904@nixpkgs.nixlore.dev>
References: <68836@nixpkgs.nixlore.dev> <68836.rc324459904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68836#discussion_r324460329
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wacomtablet-kcm/default.nix b/pkgs/tools/misc/wacomtablet-kcm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  plasma-workspace, libwacom, xf86_input_wacom
> +}:
> +
> +mkDerivation {
> +  name = "wacomtablet-kcm";
> +  version = "3.2.0";
> +  src = fetchurl {
> +    url = "mirror://kde/stable/wacomtablet/3.2.0/wacomtablet-3.2.0.tar.xz";

This doesn't currently work as `name`/`pname` is `wacomtablet-kcm`, while the upstream source is named `wacomtablet`. I appended "kcm" to the package name as I thought it would be clearer in the context of nixpkgs, but I could rename it "wacomtablet" to match upstream.
