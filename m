From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per package CPU optimized CFLAGS
Date: Sat, 05 Apr 2014 21:34:38 +0000
Message-ID: <305.c39651524@nixpkgs.nixlore.dev>
In-Reply-To: <305@nixpkgs.nixlore.dev>
References: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305#issuecomment-39651524
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's harder to do in general, but for the majority of packages (i.e. those that use `makeOverridable`, which is called as part of `callPackage`) you could make an overridden `stdenv` and then use `deepOverride` on the package you want to override the dependencies of.
