From: "sriemer" <sriemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at 0.4.1
Date: Fri, 04 Jan 2019 16:01:53 +0000
Message-ID: <53407.c451485543@nixpkgs.nixlore.dev>
In-Reply-To: <53407@nixpkgs.nixlore.dev>
References: <53407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53407#issuecomment-451485543
X-GitHub-Login: sriemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--enable-multilib` option of `ugtrain` compiles the function hooking libs `libmemhack` and `libmemdisc` in their 32 bit variants additionally. This is basically only needed for proprietary games which still haven't understood that they should provide 64 bit binaries for Linux. I'd suggest to keep it disabled.
Otherwise, a package named e.g. `glibc-devel-32bit` is required additionally.
