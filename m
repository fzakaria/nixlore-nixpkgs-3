From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg fails to use yubikey
Date: Tue, 14 Apr 2020 14:37:46 +0000
Message-ID: <85127.c613481263@nixpkgs.nixlore.dev>
In-Reply-To: <85127@nixpkgs.nixlore.dev>
References: <85127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85127#issuecomment-613481263
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this:
```sh
$(nix-build --no-out-link -E 'with import <nixpkgs> {}; gnupg.override { libusb = libusb1; }')/bin/gpg --card-status
```
now fails (without pcscd daemon)
