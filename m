From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 2.6.3 -> 2.7.1
Date: Thu, 09 Jul 2015 08:57:32 +0000
Message-ID: <8712.c119880089@nixpkgs.nixlore.dev>
In-Reply-To: <8712@nixpkgs.nixlore.dev>
References: <8712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8712#issuecomment-119880089
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It basically clears PATH and other environment variables to help prevent your local system from potentially propogating something to the build causing it to succeed locally, but would not be reproducible on all systems.  It isn't full proof, but it helps in some cases. https://github.com/NixOS/nix/blob/master/scripts/nix-build.in#L272L273
