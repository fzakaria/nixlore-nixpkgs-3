From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes: can't start vms created in different versions
Date: Mon, 25 Mar 2019 22:02:36 +0000
Message-ID: <57931.c476394894@nixpkgs.nixlore.dev>
In-Reply-To: <57931@nixpkgs.nixlore.dev>
References: <57931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57931#issuecomment-476394894
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It writes the full path of `qemu-system-x86_64` in the configuration file (for instance `/nix/store/5a2gv548h6wlsb96w2w07h69z0gjccbj-qemu-3.1.0/bin/qemu-system-x86_64`) and obviously that stops working when `qemu` is rebuilt and stored in a different sub directory in `/nix/store`.

Every time this happens I edit the configuration files to update the path. It is a nuisance.
