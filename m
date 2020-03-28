From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.soundcard: init at 0.3.3
Date: Sat, 28 Mar 2020 06:37:53 +0000
Message-ID: <83065.r383288733@nixpkgs.nixlore.dev>
In-Reply-To: <83065@nixpkgs.nixlore.dev>
References: <83065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83065#pullrequestreview-383288733
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good to see you looking into this package, I need it as well.

So, the wrapping part needs to be removed. Patching the Python code to hardcode the path to pulseaudio is the correct approach. Have a look in `python-modules` for examples, grep for `stdenv.hostPlatform.extensions.sharedLibrary`.
