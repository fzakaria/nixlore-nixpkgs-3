From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 18:15:26 +0000
Message-ID: <85039.rc693537753@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc693528235@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc693528235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693537753
X-GitHub-Login: SuperSandro2000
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

Commands always use the multiline strings that it is clear that it is a command and there where occasions where the new line at the end was missing and caused the command to be not executed.
