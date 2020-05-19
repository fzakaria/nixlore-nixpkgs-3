From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference with install nixpkgs.xxx and nixpkgs.haskellPackages.xxx
Date: Tue, 19 May 2020 06:50:42 +0000
Message-ID: <88042.c630620886@nixpkgs.nixlore.dev>
In-Reply-To: <88042@nixpkgs.nixlore.dev>
References: <88042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88042#issuecomment-630620886
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the relevant bit from Infinisil:

> I think a proper fix for this would be to only link libraries to $out/lib/links that have non-colliding names, while leaving the others in the dynamic-library-dirs of each individual package.

Making `enableSeparateBinOutput` the default would be great but is only a partial solution to these build errors (and it's a lot of work!). I don't think we need to explore that here, or `justStaticExecutables` for that matter.
