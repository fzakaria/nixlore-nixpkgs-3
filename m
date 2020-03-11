From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Wed, 11 Mar 2020 16:25:00 +0000
Message-ID: <75312.rc391098049@nixpkgs.nixlore.dev>
In-Reply-To: <75312.rc389424671@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.rc389424671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r391098049
X-GitHub-Login: doronbehar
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

> I am okay to drop "bash-completion" patch at all, btw. Is it solution?

@KAction I cloned the repo from http://git.marmaro.de/?p=mmh and I noticed some commits are by you. Have you tried suggesting upstream your bash completion patch as well?

> BTW, what about packaging not release + patches, but "master" (431604647f89d5aac7b199a7883e98e56e4ccf9e) at time of writing?

I'm not sure how to judge on this one. However I _can_ testify there are no significant changes between 0.4 and master.
