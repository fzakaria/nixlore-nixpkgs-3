From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Documentation indexes
Date: Wed, 19 Aug 2015 12:31:48 +0000
Message-ID: <9326.c132573880@nixpkgs.nixlore.dev>
In-Reply-To: <9326@nixpkgs.nixlore.dev>
References: <9326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9326#issuecomment-132573880
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij, don't believe that patching `buildenv.pl` the way you suggest would accomplish anything. Every package with info documentation has a `share/info/dir` file -- so if you install two of them into a profile, you'll just get a file conflict. What is required, really, is for all those `dir` files to be merged, and we don't have any mechanism in Nix that could easily do that (and one can debate whether such a mechanism is desirable in the first place).
