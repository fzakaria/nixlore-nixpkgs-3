From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Sun, 18 Dec 2016 23:47:22 +0000
Message-ID: <21273.c267856236@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-267856236
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment is bad news, either we need to ask @alexanderkjeldaas what boot problems did he have with that patch, or do extensive testing by ourselves. I'm willing to volunteer and cherry-pick it later when I have time, but maybe you need some complex initrd to bump into those problems.

From your description I'm not sure what would "having hardlinks have different inode numbers" mean in CPIO. If those were files, that would mean you have essentially made a copy (if I'm incorrect, please point that out!). Would it work that way here automatically, just by changing inode number in some map? I'm pointing to that because if there are indeed problems maybe it has something to do with them.

(to the new comment) Why do you think you have misunderstood it? It seems to mean boot problems with this patch to me.
