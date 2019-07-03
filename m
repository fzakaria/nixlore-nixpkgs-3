From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2019.01.20 -> 2019.07.01
Date: Wed, 03 Jul 2019 21:30:31 +0000
Message-ID: <64255.rc300160695@nixpkgs.nixlore.dev>
In-Reply-To: <64255.rc300097319@nixpkgs.nixlore.dev>
References: <64255@nixpkgs.nixlore.dev> <64255.rc300097319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64255#discussion_r300160695
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/revert-uncaught-exceptions.patch b/pkgs/applications/editors/kakoune/revert-uncaught-exceptions.patch
> @@ -0,0 +1,73 @@
> [...]
> +Date: Wed, 3 Jul 2019 12:31:58 -0400
> +Subject: [PATCH] Revert "Fix BufferedWriter triggering std::terminate on
> + exception when writing"
> +
> +This reverts commit 262ef9b4e3d8bcd9252603778a12a3900024f23c.
> +
> +This requires the Mac OS C++ ABI to be >= 10.12, which is not currently
> +the case on the Nix build system.

I mentioned it on IRC, but I'm not sure if @mawww was around.  The reverted commit actually reinstates a regression - a possible SEGV when saving some files in some cases.

Here's the part I don't quite understand, and I sent @matthewbauer an e-mail.  I think Nix [*wants* to be on Mac OS 10.12 ABI](https://matthewbauer.us/blog/darwin-stdenv-update.html), and this was an oversight, something that is in progress, or something to be updated as demand requires.  If so, fixing *that* would solve this problem and not introduce the regression.

Kakoune has adopted c++17 as required for the C++ compiler, so I guessed that supporting < OS X 10.12 (released 2016) wouldn't be interesting, especially since re-solving the regression looked complicated.

Here's my [build log](https://gist.github.com/eraserhd/9c630ef2b6844790c178d5f80a551339) for reference.
