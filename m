From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Sun, 06 Jan 2019 08:10:02 +0000
Message-ID: <46842.c451723540@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-451723540
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of `buildPython*`, everything that's given is passed along to `stdenv.mkDerivation`, it's just that along the way it modifies some attributes. At the time when I added this it was hard to say whether reusing `overrideAttrs` for this would be a problem, but in retrospect I think it could have been fine.

I agree with you that it could be confusing if a `build*Package.overrideAttrs` behaves somewhat differently from `stdenv.mkDerivation.overrideAttrs`. So that would be a good argument *against* reusing `overrideAttrs`.
