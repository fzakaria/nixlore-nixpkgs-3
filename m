From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sat, 24 Sep 2016 03:48:09 +0000
Message-ID: <18842.c249343062@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249343062
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't imagine a scenario where you wouldn't want atomic flushing. IMO, always automatically adding `flush ruleset` to the top of the file is the simplest and thus best solution - no special `ExecReload` rule, impossible to forget it using `nft`, don't need to document how to enable it because it's always on.

If there is a good reason not to use atomic flushing, I would like to hear about it.
