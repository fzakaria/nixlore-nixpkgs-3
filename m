From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Wed, 28 Apr 2021 12:18:32 +0000
Message-ID: <82410.c828407438@nixpkgs.nixlore.dev>
In-Reply-To: <82410@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#issuecomment-828407438
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GuillaumeDesforges I've been running ``nix-review`` for about 45 mins, and the tests seem to be taking most of the runtime. Would you be able to figure out some of the slowest tests and disable them? The point of the nix tests isn't to comprehensively unittest the software, more to check that it isn't obviously broken, and I personally feel like it isn't worth the computational time running full tests for "leaf" packages like this which will likely only have a few users.

I suggestion:
* running the build temporarily with ``pytestFlagsArray = [ ... "--durations=20" ];``, ``nix-build -A python3Packages.scikit-survival`` 
* disable any obviously slow tests (i.e. ``disabledTests = [ "test_name_1" "test_name_2" ]``. I commonly use a threshold of ~10 seconds, but up to you.
