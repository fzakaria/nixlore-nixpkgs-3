From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: make overriding the install path easier
Date: Mon, 17 Sep 2018 21:23:06 +0000
Message-ID: <46742.c422176454@nixpkgs.nixlore.dev>
In-Reply-To: <46742@nixpkgs.nixlore.dev>
References: <46742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46742#issuecomment-422176454
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`prefix` is set [here](https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/stdenv/generic/setup.sh#L597), before `nix-shell` leaves you in `bash`. To change the install locations, you have to change [all output variables and `prefix`](https://github.com/dezgeg/nix-debug-shell/blob/6036010a46710cb672af9c591c6fc6157f0aba75/env.sh#L148-L160). `nix-debug-shell` does this for you, unpacks the source into a temporary directory, and defines [some commands](https://github.com/dezgeg/nix-debug-shell/blob/6036010a46710cb672af9c591c6fc6157f0aba75/env.sh#L74-L142) to run phases.
