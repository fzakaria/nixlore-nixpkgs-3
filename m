From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override package version help
Date: Fri, 19 May 2017 10:50:23 +0000
Message-ID: <25912.c302672119@nixpkgs.nixlore.dev>
In-Reply-To: <25912@nixpkgs.nixlore.dev>
References: <25912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25912#issuecomment-302672119
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ob7 use `overrideAttrs` instead of `overrideDerivation`. The latter overrides the call to `derivation` whereas the former overrides the call to `stdenv.mkDerivation`. Even so, when you override the call you also have to pass in a `src` again or it will still use the old `src` argument.
