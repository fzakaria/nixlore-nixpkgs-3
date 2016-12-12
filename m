From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_containers:_fix_broken_/etc/hosts_entries_when_?= =?utf-8?q?localAddress_contains_=E2=80=A6?=
Date: Mon, 12 Dec 2016 17:28:52 +0000
Message-ID: <20956.c266494829@nixpkgs.nixlore.dev>
In-Reply-To: <20956@nixpkgs.nixlore.dev>
References: <20956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20956#issuecomment-266494829
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why netmask is included into `localAddress` attribute. Shouldn't it be separate attribute? For example, I refer via `config.containers.ccc.localAddress` to my container IP, and I'm bitten by the fact that `localAddress` has different syntax for bridge and veth. @kampfschlaefer ?
