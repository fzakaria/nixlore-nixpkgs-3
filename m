From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Mon, 25 Jan 2016 01:37:21 +0000
Message-ID: <11798.c174367993@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-174367993
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are rather a lot of arguably problematic shell scripts that make use of utilities. `write-mirror-list.sh` uses `grep`, and `setup.sh` from the generic stdenv uses `tar`, as examples.

Perhaps this kind of explicit dependency tracking isn't realistic for `nixpkgs`, and people would rather have these things white listed in some way. It takes hours of compiling to get to a point where these errors come out, and I'm not sure how much more of it I can reasonably do as this seems like perhaps a deliberate choice in the way `nixpkgs` is designed.

Non-Linux platforms could alternately be supported by patching on an as-needed basis.
