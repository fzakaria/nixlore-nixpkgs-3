From: "superm1" <superm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Wed, 15 Aug 2018 19:04:38 +0000
Message-ID: <45075.c413301654@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-413301654
X-GitHub-Login: superm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also where is your ESP located?  I'm guessing it's `/boot/efi` If it's `/boot`, then i would expect it to fail on fwupd 1.1.0 due to missing https://github.com/hughsie/fwupd/commit/9bdbbc5ca8349661f2d664c8f9529070159c6e37

It would be good if you can please share the output from the daemon in verbose mode (add `--verbose` to the unit `ExecStart`).
