From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Fri, 02 Aug 2019 15:04:13 +0000
Message-ID: <64985.c517734940@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-517734940
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* you can try scanimage as root (to rule out permission errors)
* also try `sane-find-scanner` as user and root
* does your scanner show up in lsusb ?
* does LD_LIRARY_PATH contain a directory containing `libsane-utsushi.so` ?
* does `$SANE_CONFIG_DIR/dll.conf` mention utsushi ?
* utsushi contains an executable (`result/bin/utsushi`), maybe try scanning with it ?
* you can read the `PROBLEMS` section of `man sane` for some other pointers
