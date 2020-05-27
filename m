From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 cannot be (cross-)built
Date: Wed, 27 May 2020 10:57:41 +0000
Message-ID: <88554.c634585071@nixpkgs.nixlore.dev>
In-Reply-To: <88554@nixpkgs.nixlore.dev>
References: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554#issuecomment-634585071
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 `gcc7` in my case comes as a dependency from cudatoolkit, as specified here: https://github.com/NixOS/nixpkgs/blob/39d2c57b7d0853afa5eaa916b34789769f4312a8/pkgs/development/compilers/cudatoolkit/default.nix#L114.

Internally this gcc then ends up being called by the `nvcc` compiler. Since `cudatoolkit` and thus `nvcc` is distributed as a binary, it can only do host-host compilation (without hacking it up and with how the derivation is written, anyway). This to me seems to indicate that `gcc7` being specified there is correct, so having `gcc7` cross-building would be great.
