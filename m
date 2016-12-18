From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Sun, 18 Dec 2016 23:32:24 +0000
Message-ID: <21273.c267855436@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-267855436
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar as far as I can tell, the change to clean-cpio is to make explicit that entries are assigned sequential inode numbers based on input order and not taking into account hardlinking at all. If `B` is a hardlink to `A`, they'd receive different inode numbers, whereas ordinarily they'd have the same inode (I guess).
