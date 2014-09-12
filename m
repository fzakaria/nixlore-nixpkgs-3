From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve ruby support
Date: Fri, 12 Sep 2014 18:55:13 +0000
Message-ID: <3509.c55445630@nixpkgs.nixlore.dev>
In-Reply-To: <3509@nixpkgs.nixlore.dev>
References: <3509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3509#issuecomment-55445630
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

#3491 improves packaging of Ruby libs, while this PR improves the state of the packaged Ruby interpreters.

The _vast_ majority of Rubyists use the RVM (Ruby Version Manager) to fetch, patch and compile their Rubies. This holds true for both local development _and_ production use (almost no one uses their platform's package manager to install Ruby). Due to the heavy use of RVM, there are plenty of _critical_ bugs and performance problems in the official Ruby implementation (MRI) that are only resolved with the use of RVM's patch set (because RVM handles this, and everyone uses RVM, there's no pressure on the Ruby maintainers to officially develop and serve these patches - so they don't). This PR adds a couple more Rubies, makes the naming consistent, and then applies the RVM patches to each.

I'd like to use Nix to package my company's Rails app, but without this PR the Ruby VM immediately segfaults when opening a socket, because Ruby 2.1.0 is _that_ broken.

I'll fix the merge conflicts later today - thanks for letting me know that it no longer applies cleanly.
