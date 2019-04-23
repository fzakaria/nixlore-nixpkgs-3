From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Tue, 23 Apr 2019 23:31:14 +0000
Message-ID: <58606.c486011187@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-486011187
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out `dontStripHost = true` is what we needed, this is my `gmp`:
```
$ nix-store -qR result
/nix/store/xf2g58x8fnb5d4mvmns86zrvz9xpdsp6-glibc-2.27-armv7l-unknown-linux-gnueabihf
/nix/store/2ahiwgzl11wmg4yc1lw0rx2c98nqya0v-armv7l-unknown-linux-gnueabihf-stage-final-gcc-7.4.0-lib
/nix/store/950smj8610ibiky1ihfk671i9gx2786q-gmp-6.1.2-armv7l-unknown-linux-gnueabihf
```
_even_ smaller than before, thanks for your help @Thra11!

wouldn't it be sane to never call `strip` on binaries of a different arch? instead only call the cross-tools `strip`? (cc @Ericson2314)
