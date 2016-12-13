From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_containers:_fix_broken_/etc/hosts_entries_when_?= =?utf-8?q?localAddress_contains_=E2=80=A6?=
Date: Tue, 13 Dec 2016 10:17:48 +0000
Message-ID: <20956.c266700266@nixpkgs.nixlore.dev>
In-Reply-To: <20956@nixpkgs.nixlore.dev>
References: <20956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20956#issuecomment-266700266
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a simple solution, yes. More complicated is to create custom `networkAddress` option, that is parsed into `networkAddress.ip` and `networkAddress.netmask`, so you can refer to IP later like `config.containers.ccc.localAddress.ip`. Though if I'm the only with problem, perhaps I should always use `head (splitString "/" config.containers.ccc.localAddress)` in my scripts.

BTW, I'm very unfamiliar with bridges, though I do use them. 
Can't the mask (`/24`) be extracted from host bridge, like `toString (lib.head (config.networking.interfaces.${bridge}.ip4)).prefixLength` ?
