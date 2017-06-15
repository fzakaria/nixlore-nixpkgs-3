From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Thu, 15 Jun 2017 16:26:40 +0000
Message-ID: <26561.c308794434@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-308794434
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really familiar with `haskellPackages`, but why do you need to use `override` when you can use `extend`? I think the whole idea is to only override the set through the fixed-point combinator. Therefore, I think the `override` should actually be removed (which was likely added by `callPackage`).
