From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc can fail to find header files (and libraries?) when building packages
Date: Tue, 07 Jul 2015 13:09:41 +0000
Message-ID: <8676.c119198900@nixpkgs.nixlore.dev>
In-Reply-To: <8676@nixpkgs.nixlore.dev>
References: <8676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8676#issuecomment-119198900
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, paths starting with 2 slashes are interpreted in an implementation-defined manner. However, paths starting with 3 or more slashes _need_ to be interpreted as if they only had 1 slash. So we should fix this.

Also, if the build script uses a`/../` component in the path, it can cause the `badPath` function to exhibit a false positive or a false negative behavior. 

It is especially perplexing when you know the file existed at the time gcc failed, it works fine when you compile manually (even when you try it with `nix-shell` without `--pure`), but still it fails with `nix-build`...
