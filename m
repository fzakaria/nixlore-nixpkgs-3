From: "stgraber" <stgraber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Sun, 06 Aug 2017 01:08:16 +0000
Message-ID: <27967.c320479258@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320479258
X-GitHub-Login: stgraber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those lxc.net config options are for standalone LXC, not for a system using LXD.

By the looks of it, you've configured your system to have a bridge called lxdbr0 which is created by the system itself rather than LXD. I'd recommend you undo that bit of configuration and then create the bridge in LXD itself, easiest is through "lxd init" but you can use "lxc network create" too.
