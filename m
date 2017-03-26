From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shrink GCE bootstrap image to minimum size, and auto-expand it to actual size on first boot.
Date: Sun, 26 Mar 2017 17:40:11 +0000
Message-ID: <24360.r29075137@nixpkgs.nixlore.dev>
In-Reply-To: <24360@nixpkgs.nixlore.dev>
References: <24360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24360#pullrequestreview-29075137
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!
#24267 also addresses kernel.yama.ptrace_scope, just for reference.
Also I had to resize the filesystem manually, we might want to configure `fileSystems."/".autoResize = true` for the bootstrap image.
