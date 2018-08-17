From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-review: 0.4.0 -> 0.5.0
Date: Fri, 17 Aug 2018 14:23:04 +0000
Message-ID: <45267.rc210925672@nixpkgs.nixlore.dev>
In-Reply-To: <45267.patch.a8e5f622f254@nixpkgs.nixlore.dev>
References: <45267@nixpkgs.nixlore.dev> <45267.patch.a8e5f622f254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45267#discussion_r210925672
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-review/default.nix b/pkgs/tools/package-management/nix-review/default.nix
> @@ -3,27 +3,23 @@
> [...]
> -
> -  preFixup = ''
> -    wrapProgram $out/bin/nix-review --prefix PATH : ${stdenv.lib.makeBinPath [
> -      git nix
> -    ]}
> -  '';
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ nix git ]}"

why can't those be detected from `buildInputs` or `nativeBuildInputs` by make script?
