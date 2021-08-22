From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 16:59:01 +0000
Message-ID: <85039.rc693529358@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc693528235@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc693528235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693529358
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vm-tools/default.nix b/pkgs/os-specific/linux/vm-tools/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "vm-tools";
> +  inherit (linux) version src;
> +
> +  makeFlags = [ "sbindir=${placeholder "out"}/bin" ];
> +
> +  preConfigure = "cd tools/vm";

this seems inconsistent with your other suggestions where you prefer a compacter style (i'm referring to the `'' +` suggestions)
also, this change can be made if that line ever has to be multi-line, which seems quite unlikely
