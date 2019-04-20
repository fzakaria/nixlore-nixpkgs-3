From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] phpPackages: update php packages
Date: Sat, 20 Apr 2019 12:32:46 +0000
Message-ID: <59904.c485109786@nixpkgs.nixlore.dev>
In-Reply-To: <59904@nixpkgs.nixlore.dev>
References: <59904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59904#issuecomment-485109786
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`oci8` builds for php 7.1 and 7.2, but not 7.3. Unfortunately it appears this is the case in 19.03 as well... so unrelated to this PR. Everything OK with building `oci8` on this PR from my perspective.

NOTE: from oci8 2.2.0 changelog:
> Fixed installation on PHP 7.3.

I have confirmed this version bump fixes the build: https://github.com/NixOS/nixpkgs/commit/bd44f7a6413b2d299a9f7ac49ce09338068b8a49 and I will update when I have run proper tests.

~~@Izorkin please feel free to include the commit I have posted into this PR.~~
I have created https://github.com/NixOS/nixpkgs/pull/59926 for the oci8 bump as it will need to be backported as a break fix.
