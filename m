From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veracrypt: 1.22 -> 1.23 / truecrypt: remove and alias to veracrypt
Date: Thu, 25 Oct 2018 09:30:51 +0000
Message-ID: <49074.c432981520@nixpkgs.nixlore.dev>
In-Reply-To: <49074@nixpkgs.nixlore.dev>
References: <49074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-432981520
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @dsferruzza 

All good questions so here we go:

1. I explained the reason to remove the wxGUI build switch [in my comment above](https://github.com/NixOS/nixpkgs/pull/49074#issuecomment-432799041) : basically setting `NOGUI=1` was not sufficient to build VC with text-only interface **and** the normal build exposes **both** GUI and text UI (`veracrypt --text --help` for example or short form `veracrypt -t -h`) so it is perfectly usable via CLI even when built with wxGTK

2. Licensing: [official website explains](https://www.veracrypt.fr/en/VeraCrypt%20License.html) that VC is dual-licensed under `Apache License 2.0` and `TrueCrypt License version 3.0`. I added both in our package definition to translate this dual-licensing. Moreover, since the TC license is not really considered a free/FLOSS license, adding the ASL2 gives us some 'warranty' that we can indeed redistribute VeraCrypt as a free software

3. `install` is just a coreutils command that is useful for packaging because it allows to set rights, modes, owners and create directories as well as copying files. Basically does the same thing as mkdir+cp+chown but I favor one-liners 😸 

Nice day to you too and thanks for reviewing.

/cc @ryantm too as maintainer of truecrypt
