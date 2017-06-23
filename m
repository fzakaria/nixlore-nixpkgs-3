From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Fri, 23 Jun 2017 11:30:07 +0000
Message-ID: <26287.c310642442@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-310642442
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, but how? If you have `pkgs_multiarch.<system>.foo` then I see no simple way to specify a package for a user because they have to specify either a path (string) or both `arch32.foo` and `arch64.foo` (as we do now). In fact one can think of `pkgs` and `pkgs.pkgsi686Linux` as members of that set, so if we can figure out how can it work nicely we may not even need `pkgs_multiarch` - but I see no immediate solution...
--
Nikolay (from phone).
