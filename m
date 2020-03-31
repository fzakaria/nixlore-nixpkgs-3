From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 31 Mar 2020 19:13:08 +0000
Message-ID: <61253.c606819239@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-606819239
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another hypothesis about what's happening: In the case of the override, PYTHONPATH has 3 entries, and the first two are the wrong version of opencv, the third is the right one.
Not sure yet how this relates to the whole python environment generation process but I guess it makes sense such that python packages all come from one global scope, not individual package-local scopes.
So bascally if packages need different versions of other packages, you're screwed. Luckily we don't.

-- well, at least with this PYTHONPATH stuff.
tl;dr: The python infra puts everything in PYTHONPATH, and if you have multiple versions of a package, the first one in the path wins.
