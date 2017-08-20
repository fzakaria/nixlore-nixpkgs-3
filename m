From: "moxian" <moxian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit: links to patches are broken
Date: Sun, 20 Aug 2017 05:52:32 +0000
Message-ID: <28084.c323565441@nixpkgs.nixlore.dev>
In-Reply-To: <28084@nixpkgs.nixlore.dev>
References: <28084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28084#issuecomment-323565441
X-GitHub-Login: moxian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered the same problem during installation of nixos.
This is about the file at nixpkgs/pkgs/development/libraries/polkit/default.nix - the urls in the "patches" list should be changed from `http://pkgs.fedoraproject.org/cgit/rpms/polkit.git/plain/<filename>?id=fa6fd575804de92886c95d3bc2b7eb2abcd13760` to `https://src.fedoraproject.org/rpms/polkit/raw/fa6fd575804de92886c95d3bc2b7eb2abcd13760/f/<filename>`

P.s.: and for anyone stumbling upon this in the internim - changing the links as described above in the /nix/store/9lgwbia444qsvh3w124b2c5dwwxm8my9-nixpkgs-17.09pre112229.e619ace733/nixpkgs/pkgs/development/libraries/polkit/default.nix fixes the problem, and allows nixos to proceed with installation.
