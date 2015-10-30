From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: do not override mkDerivation
Date: Fri, 30 Oct 2015 21:00:20 +0000
Message-ID: <10727.c152650016@nixpkgs.nixlore.dev>
In-Reply-To: <10727@nixpkgs.nixlore.dev>
References: <10727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10727#issuecomment-152650016
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, there is no ambiguity between `stdenv.mkDerivation` and `haskellPackages.mkDerivation`. The fact that that these two functions have the same name communicates that they do something conceptually similar, and the fact that they exist in different name spaces communicates that despite those similarities they are not identical, i.e. not the same function. That's a perfectly accurate depiction of reality, and I don't see what we'd gain by renaming the function (other than upsetting people who depend on that name in their own code).
