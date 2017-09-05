From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable is broken on Debian 9
Date: Tue, 05 Sep 2017 14:24:27 +0000
Message-ID: <29014.c327191636@nixpkgs.nixlore.dev>
In-Reply-To: <29014@nixpkgs.nixlore.dev>
References: <29014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29014#issuecomment-327191636
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never use `ldd` from the system on nix binaries, use the one from nixpkgs: `$(nix-build --no-out-link -A glibc.bin)/bin/ldd`.

Also check that `LD_LIBRARY_PATH` is unset.
