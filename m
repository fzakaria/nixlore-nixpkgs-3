From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Tue, 10 Mar 2020 21:46:25 +0000
Message-ID: <75312.rc390630314@nixpkgs.nixlore.dev>
In-Reply-To: <75312.rc389424671@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.rc389424671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r390630314
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mmh";
> +  version = "0.4";
> +  buildInputs = [ ncurses ];
> +  patches = [
> +    ./patches/adjust-bash-completion-script.patch
> +    ./patches/fix-spelling-errors.patch
> +    ./patches/multipart-ascii.patch

"Multipart" patch is applied upstream, "bash-completion" and "spelling" are written by me and copied from Debian package.

There is no "stable" location, as in sense of "qmail-patches" (https://tomclegg.ca/qmail/).
