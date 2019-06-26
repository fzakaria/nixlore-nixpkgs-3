From: "OpenSourceAnarchist" <OpenSourceAnarchist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt "clear linux" patches?
Date: Wed, 26 Jun 2019 14:26:18 +0000
Message-ID: <63708.c505899507@nixpkgs.nixlore.dev>
In-Reply-To: <63708@nixpkgs.nixlore.dev>
References: <63708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63708#issuecomment-505899507
X-GitHub-Login: OpenSourceAnarchist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I agree that creating multiple platforms for binary redistribution would be inefficient and having users build packages themselves is a much better solution. As a previous GentooLTO user, I would LOVE to have an easy way to build everything with `-march=native -O3 (or -O2 -ftree-vectorize) LTO, and graphite optimizations`. Then, being able to override individual packages with "toned down" flags if necessary. This is a very Gentoo-y thing and there isn't a reason to _not_ allow NixOS users to do the same thing if desired, so long as they accept the consequences and additional work involved.

I would also love to see LTO enabled tree-wide after a GCC/LLVM upgrade. Theoretically, every package _should_ work with it, so finding packages and reporting bugs upstream would be extremely beneficial.

I'm being completely honest here: NixOS could capture a huge percentage of Gentoo users by allowing users to have these features (setting custom CFLAGS/CXXFLAGS/LDFLAGS and overriding for packages). I'm falling in love with NixOS and am willing to give up Gentoo for it, but I miss the simple MAKEOPTS configuration. There is a whole group of people who will do anything for an extra 1% performance gain, even if it is a placebo effect!
