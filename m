From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: Use system ffmpeg on aarch64
Date: Mon, 20 Aug 2018 06:49:24 +0000
Message-ID: <45122.c414214244@nixpkgs.nixlore.dev>
In-Reply-To: <45122@nixpkgs.nixlore.dev>
References: <45122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45122#issuecomment-414214244
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a few changes:
* Rephrased the `qmakeFlags` expression so that it evaluates to exactly the same list as before on non arm platforms
* Fixed the change to `propagatedBuildInputs` (previously it said `(!stdenv.isAarch32 || stdenv.isAarch64)`)
* Replaced `stdenv.isAarch*` with `stdenv.hostPlatform.isArm` so as to be correct for cross-compilation
