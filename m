From: "williamyaoh" <williamyaoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeX Live: `mptopdf` is broken
Date: Sun, 26 Mar 2017 05:10:02 +0000
Message-ID: <24343.c289259061@nixpkgs.nixlore.dev>
In-Reply-To: <24343@nixpkgs.nixlore.dev>
References: <24343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24343#issuecomment-289259061
X-GitHub-Login: williamyaoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some other Perl scripts in the TeX Live source repo that *also* have this weird
pseudo-shebang line:

https://www.tug.org/svn/texlive/trunk/Master/texmf-dist/scripts/context/perl/

They're not installed as part of the `basic-scheme` derivation, but they might be installed as
part of other TeX packages, and would likely need patching as well.
