From: "jmagoon" <jmagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayfire: init at 3.6.1
Date: Fri, 07 Sep 2018 15:53:18 +0000
Message-ID: <46133.c419483743@nixpkgs.nixlore.dev>
In-Reply-To: <46133@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133#issuecomment-419483743
X-GitHub-Login: jmagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you're totally correct. I'll pull the PR and work on one that properly
adds runtime dependencies.

On Fri, Sep 7, 2018 at 2:41 AM Sarah Brofeldt <notifications@github.com>
wrote:

> *@srhb* commented on this pull request.
> ------------------------------
>
> In pkgs/development/libraries/arrayfire/default.nix
> <https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215886983>:
>
> > @@ -0,0 +1,26 @@
> +{  stdenv, lib, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "3.6.1";
> +  name = "arrayfire-${version}";
> +  src = fetchurl {
> +    url = "http://arrayfire.s3.amazonaws.com/3.6.1/ArrayFire-v3.6.1_Linux_x86_64.sh";
> +    sha256 = "14qsdbq2yz5bmj5zg4y8sb9pybz2h41zsc3fqv9nhmfmllb004gc";
> +  };
> +
> +  phases = "installPhase";
> +
> +  installPhase = ''
> +    bash ${src} --include-subdirs --prefix=$out
>
> I agree that it doesn't look like a trivial build. I'll remark this for
> review, and maybe someone else can take a look. As far as I can see, the
> .sh as built doesn't correctly link dependencies anyway, so I don't think
> this is a functional approach either.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215886983>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ADids7g0EluGyHzjCkz9csMqTY1tYgkXks5uYjFGgaJpZM4WcN2C>
> .
>

--
Jon Magoon | 865-712-6217
