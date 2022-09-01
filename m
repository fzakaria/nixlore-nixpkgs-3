From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Thu, 01 Sep 2022 18:34:44 +0000
Message-ID: <54707.c1234642244@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1234642244
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MikiVanousek what's the content of `/etc/fstab` and the output of `mount`? Also `boot.tmpOnTmpfs`, `boot.tmpOnTmpfsSize` override this via a different mechanism and will probably conflict if both `fileSystems."/tmp"` and `boot.tmpOnTmpfs` is used.
Output of `ls /etc/systemd/system/*.mount` would also be useful.
