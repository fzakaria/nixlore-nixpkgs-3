From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Thu, 09 Apr 2020 14:59:30 +0000
Message-ID: <84819.c611575388@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-611575388
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible you're attempting to use a usb connected scanner? If so, it might be that it attempts to dynamically load the libusb so. This is not something I tested when I added support for brscan4 as my scanner is connected via ethernet. This might not be be too hard to support. One first step would be to run scanimage with `LD_LIBRARY_PATH=/nix/store/path/to/libusb2/lib:$LD_LIBRARY_PATH scanimage -L` and see if it helps.
