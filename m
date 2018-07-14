From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sat, 14 Jul 2018 02:02:37 +0000
Message-ID: <43369.c404991055@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404991055
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I have investigated this difference now:

I have built the mini `scotty` app `blank-me-up` with `--disable-executable-stripping`, run `nm -g blank-me-up | cut '-d ' -f3 | sort`, for every line removed everything up to the first underscore (to remove package IDs), and thus produced the following two symbol files, one for my old approach with `crossSystem` and one for the new approach with `pkgsMusl`:

* [blank-me-up-symbols-crossSystem-musl.txt](https://github.com/NixOS/nixpkgs/files/2194577/blank-me-up-symbols-crossSystem-musl.txt)
* [blank-me-up-symbols-pkgsMusl.txt](https://github.com/NixOS/nixpkgs/files/2194578/blank-me-up-symbols-pkgsMusl.txt)

`diff`ing those shows that with `pkgsMusl` a lot more symbols are missing from the binary, so it's really only linking in code that is uses.

Totally awesome!

I don't know yet why this difference exists, maybe you can tell me @dtzWill.
