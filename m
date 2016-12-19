From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Mon, 19 Dec 2016 02:56:19 +0000
Message-ID: <21273.c267871216@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-267871216
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm 

> as far as I can tell, the change to clean-cpio is to make explicit that entries are assigned sequential inode numbers based on input order and not taking into account hardlinking at all. If B is a hardlink to A, they'd receive different inode numbers, whereas ordinarily they'd have the same inode (I guess).

No, this line:
`$ino_remap{$e->{inode}} = $ino++ unless exists $ino_remap{$e->{inode}};`

only allocates a new inode number if none has been allocated for `$e->{inode}` previously.  So if B and A are hardlinks, they should be hardlinks in the remapped version as well.

That's the idea, at least.
