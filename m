From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Fri, 07 Oct 2016 08:17:10 +0000
Message-ID: <4491.c252180142@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-252180142
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apply for more exemptions.
1. I have fixed the only non-obsolete voluntary mention of md5 in documentation (beam uses MD5 in the output independently of our uses). Should we just ignore the mentions of md5 in `doc/old/cross.txt` and grep inside `pkgs/`?
2. `lispPackages` has `md5` package. The same happens with Chicken Scheme egg list. Also, Haskell has apache-md5.
3. Is it a good idea to start printing deprecation warnings from `fetchurl` when md5 is used? Maybe `fetchgit` should just drop `md5` support and gain `sha512` support instead…
