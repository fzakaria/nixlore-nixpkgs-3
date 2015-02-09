From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfs regressions on stable kernels
Date: Mon, 09 Feb 2015 17:02:40 +0000
Message-ID: <6231.c73546145@nixpkgs.nixlore.dev>
In-Reply-To: <6231@nixpkgs.nixlore.dev>
References: <6231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6231#issuecomment-73546145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure? Doing this make it work:

<pre># modprobe crc32c
# modprobe xfs</pre>

I think it is more related to crypto ?!?

[crypto-add-missing-crypto-module-aliases.patch](http://git.kernel.org/cgit/linux/kernel/git/stable/stable-queue.git/tree/releases/3.14.31/crypto-add-missing-crypto-module-aliases.patch)
[crypto-include-crypto-module-prefix-in-template.patch](http://git.kernel.org/cgit/linux/kernel/git/stable/stable-queue.git/tree/releases/3.14.31/crypto-include-crypto-module-prefix-in-template.patch)
[crypto-prefix-module-autoloading-with-crypto.patch](http://git.kernel.org/cgit/linux/kernel/git/stable/stable-queue.git/tree/releases/3.14.31/crypto-prefix-module-autoloading-with-crypto.patch)
