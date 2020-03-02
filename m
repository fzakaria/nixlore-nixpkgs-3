From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing anything in `pkgs.pkgsMusl` causes hours-long build.
Date: Mon, 02 Mar 2020 20:31:48 +0000
Message-ID: <81137.c593606600@nixpkgs.nixlore.dev>
In-Reply-To: <81137@nixpkgs.nixlore.dev>
References: <81137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81137#issuecomment-593606600
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah pkgsMusl is not actually cross-compiled, so it is not included in cross-trunk. We could add pkgsMusl.stdenv to release.nix I think which would at least give you the toolchain to start with.
