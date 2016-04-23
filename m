From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: create parent directories
Date: Sat, 23 Apr 2016 12:59:25 +0000
Message-ID: <14909.c213736984@nixpkgs.nixlore.dev>
In-Reply-To: <14909@nixpkgs.nixlore.dev>
References: <14909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14909#issuecomment-213736984
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zgraggen , This modification will cause all the packages which are being fetched from git to be rebuild, thus we cannot accept this patch in `master`, as this would cause a lot of hashes to change, and this is not good for users who are following the unstable channel.

For mass-rebuild, we have the `staging` branch, which is where we merge all mass-rebuild changes, and this branch would later be merged in the `master` branch.

Otherwise the patch sounds good.
