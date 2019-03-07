From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crda, once again, does not build with libressl
Date: Thu, 07 Mar 2019 19:21:34 +0000
Message-ID: <56993.c470658946@nixpkgs.nixlore.dev>
In-Reply-To: <56993@nixpkgs.nixlore.dev>
References: <56993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56993#issuecomment-470658946
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting. Thanks for the idea!

Just to be clear:
```
# nixos-rebuild build
[...]
builder for '/nix/store/26d7gnfd4a6mw484r02hmld6ij5qmdd7-crda-3.18.drv' failed with exit code 2


# nix-store --query --references /nix/store/26d7gnfd4a6mw484r02hmld6ij5qmdd7-crda-3.18.drv 
[...]
/nix/store/gbv0zvrcqdxsg49y0dy3kk4hdxpkcgi7-python2.7-M2Crypto-0.30.1.drv
[...]

nix-store --query --references /nix/store/gbv0zvrcqdxsg49y0dy3kk4hdxpkcgi7-python2.7-M2Crypto-0.30.1.drv
[...]
/nix/store/jvh7nwrzcy1ms0f0rjlmwzfa3f40mj7x-libressl-2.8.3.drv
[...]
```
So, if I'm reading this right, this `m2crypto` depends only on `libressl`, and not `openssl`. Can your suggestion still be right?
