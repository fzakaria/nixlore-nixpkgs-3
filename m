From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages fails for ghcjs-ng
Date: Mon, 18 Jun 2018 04:19:55 +0000
Message-ID: <42032.c397938272@nixpkgs.nixlore.dev>
In-Reply-To: <42032@nixpkgs.nixlore.dev>
References: <42032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42032#issuecomment-397938272
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is happening because packages like `deepseq` and `base` are being installed in `/libexec` and `dlist` is being installed in `/lib` and the `ghcWithPackages` is only configuring things to look in one of those locations.

In my ignorant opinion I think the issue is that the core packages are also supposed to be in `/lib` not `/libexec`
