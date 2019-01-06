From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchutils: various fixes
Date: Sun, 06 Jan 2019 15:13:23 +0000
Message-ID: <53449.c451749012@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449#issuecomment-451749012
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patchutils` is somewhat security relevant to nix though isn't it? If there were a security issue allowing for example remote code execution on patch download, somebody could modify a patch file nixpkgs links to. Since the sha256 is only verified *after* patchutils was run (right?), that may be an issue.
