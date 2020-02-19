From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Wed, 19 Feb 2020 14:19:35 +0000
Message-ID: <79864.rc381318842@nixpkgs.nixlore.dev>
In-Reply-To: <79864.rc380787920@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev> <79864.rc380787920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#discussion_r381318842
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9210,24 +9210,66 @@ in
> [...]
> -    graphicsmagick = null;
> -    llvm = null;
> -    hdf5 = null;
> -    glpk = null;
> -    suitesparse = null;
> -    jdk = null;
> +    python = python3;
> +    sundials = sundials_2;

Yes, I really appreciate the other changes.

However, I think it'd be more clear if we'd explicitly request `sundials_2` in the function header inside `octave/default.nix` instead of overriding things in `all-packages.nix`. Looking at the upstream discussion, it seems likely we'll need to explicitly pull in a specific sundials version compatible with the current octave version anyways.

Python 3 is a bit different. I think flipping `pkgs.python` to point to `pkgs.python3` nixpkgs-wide would cause much more breakage, which is why it hasn't happened yet.

However, people still want to get rid of python2 in their closure, so they either request python3 from the function header, or by passing python3 as python into the package. To reduce complexity, just moving it into the function header might be fine aswell - it'll probably still be quite some time till there's a `python4` :-)
