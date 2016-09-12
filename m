From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Using self prevent aliasing overriden packages
Date: Mon, 12 Sep 2016 18:29:21 +0000
Message-ID: <18483.c246444563@nixpkgs.nixlore.dev>
In-Reply-To: <18483@nixpkgs.nixlore.dev>
References: <18483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18483#issuecomment-246444563
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 

> do I understand correctly, all self references should be removed for now?

As long as they don't change the hashes, yes.  Using self by-pass the fix-point by doing a fix-point within the all-packages.nix file.

Unfortunately, this is not something as trivial as a sed, as this is an highly overloaded name.
