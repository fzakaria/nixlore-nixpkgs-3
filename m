From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for mkDerivation
Date: Sat, 17 Sep 2016 19:36:18 +0000
Message-ID: <18678.c247802078@nixpkgs.nixlore.dev>
In-Reply-To: <18678@nixpkgs.nixlore.dev>
References: <18678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18678#issuecomment-247802078
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some of the arguments arent handled at the nix level, but at a bash level at build-time
src for example gets handled by the unpackPhase function in https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L548

all arguments passed to mkDerivation also become environment variables that exist during the build
