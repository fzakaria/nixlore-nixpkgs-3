From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: add criu to path and bash completions, lxc: fix bash completions
Date: Fri, 12 Jul 2019 09:21:14 +0000
Message-ID: <64532.c510816823@nixpkgs.nixlore.dev>
In-Reply-To: <64532@nixpkgs.nixlore.dev>
References: <64532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64532#issuecomment-510816823
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at https://github.com/lxc/lxd/blob/f802fbbf7442c539ac758870cc8b702dd51708c6/lxd/migrate_container.go#L43. Without it lxd can't do a live migration (move the current container's memory) to another server.
By the way those renames in `lxc` will make it load completions on demand instead of having to source the completions always. See the ` Where should I put it to be sure that interactive bash shells will find it and source it` in https://github.com/scop/bash-completion/blob/master/README.md#faq.
