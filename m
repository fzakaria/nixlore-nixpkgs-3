From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pbkbfd: Use getdelim instead of fgets
Date: Sun, 09 Jul 2017 15:45:36 +0000
Message-ID: <27258.c313927667@nixpkgs.nixlore.dev>
In-Reply-To: <27258@nixpkgs.nixlore.dev>
References: <27258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27258#issuecomment-313927667
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to me that if the user enters a NUL, the current code will ignore everything the user enters after the NUL (strlen stops at first NUL, whereas fgets is happy to continue reading until newline).

Correct, but using `getdelim` won't change that, since the required delimiter would still be a newline.

> If users feed binary data to this program, the input key passed to the kdf may be substantially shorter than expected.
> No idea if there are any practical implications re how this program is intended to be used, though.

The pbkdf2 wrapper (and that program is nothing more) exists to derive a binary key from a non-binary (human memorable) passphrase + binary (hex encoded) salt. If you already had a binary key (i.e. binary input), you wouldn't need to use a kdf.
