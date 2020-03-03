From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Tue, 03 Mar 2020 19:50:33 +0000
Message-ID: <79115.c594136026@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-594136026
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I agree GUI applications sometimes aren't well-isolated, and may behave weirdly. I didn't want to say importing from older versions of nixpkgs is beautiful  solution here - but there's ways to workaround the problem locally, without shifting maintenance burden to the nixpkgs maintainers.
A probably less hacky way could be to distribute an overlay containing the older firefox build recipe, if there's somebody maintaining that.

I'm also quite unhappy about the fact building 32 bit firefox doesn't work well currently - but simply re-adding older versions (and ignoring all the security and maintenance nightmares that come with it) doesn't fix the real problem.

If we want to make 32 bit firefox happen, we should get it to work on current versions, and talk with upstream to get it better integrated.
