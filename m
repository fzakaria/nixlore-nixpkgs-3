From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Tue, 11 Feb 2014 12:07:24 +0000
Message-ID: <1725.c34748306@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34748306
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just a good idea from a Nix perspective -- it's common sense software engineering. If you're compiling information about the properties of the `git` binary into your application, then you should also compile the path of that binary into your application! That's a good idea regardless of whether you're using Nix or not. If your software makes assumptions about the version of git you're using, then you should make sure that you're calling the version which you've used to derive those assumptions. People can have different versions of git in $PATH for any number of reasons on any other system. That's not a feature that's unique to Nix.
