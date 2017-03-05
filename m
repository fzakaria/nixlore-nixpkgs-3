From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (this time with docs)
Date: Sun, 05 Mar 2017 19:25:21 +0000
Message-ID: <23130.c284253324@nixpkgs.nixlore.dev>
In-Reply-To: <23130@nixpkgs.nixlore.dev>
References: <23130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23130#issuecomment-284253324
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profpatsch <notifications@github.com> writes:
> I see. But it should be ok to reference the derivation name and tell
> the user in a general way I think. Package names are inherently not
> very nice to have as references because it corrupts the idea of the
> *input hash* as authority of version, instead of the arbitrary package
> name.

It is tough, because the input hash isn't the deciding factor on whether
or not it is insecure. It is the source file + the patches applied to
it which make it secure or insecure, and I think he name best represents
that.. The input dependencies are not relevant. Pinning by hash is
ungainly.

Another example is the following timeline:

 * libfoo is marked insecure for reason A
 * user switches from `pkgs.libfoo` to `insecurePackages.libfoo` because
   they've decided reason A is an acceptable risk in their environment.
 * libfoo is marked as secure due to update from v1 to v2
 * libfoo is marked as insecure for reason B
 * user is not aware libfoo v2 is insecure for reason B and hasn't been
   given an opportunity to evaluate the risk of reason B.
 * user's environment gets pwnd

This is another reason I chose to avoid the `insecurePackages` route,
and stuck with a name-based whitelist.
