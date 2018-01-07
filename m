From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 16:57:05 +0000
Message-ID: <33480.rc160054556@nixpkgs.nixlore.dev>
In-Reply-To: <33480.rc160052595@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.rc160052595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160054556
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
> @@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
>      "--with-logpath=/var/log/sudo.log"
>      "--with-iologdir=/var/log/sudo-io"
>      "--with-sendmail=${sendmailPath}"
> +    "--enable-tmpfiles.d=no"

Indeed it could use a comment. I'll have to revert it to recall why this was necessary.
