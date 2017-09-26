From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 06:11:51 +0000
Message-ID: <29782.rc140964761@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140964761
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/MNI/default.nix b/pkgs/development/perl-modules/MNI/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  patches = [ ./no-stdin.patch ];
> +
> +  doCheck = false;  # TODO: almost all tests fail ... is this a real problem?
> +
> +  meta = {
> +    license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
> +  };

A maintainer must be set, did you want to maintain this package as well?
