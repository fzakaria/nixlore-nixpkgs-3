From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not clear to me how to update go packages made with go2nix
Date: Mon, 13 Mar 2017 09:10:01 +0000
Message-ID: <23416.c286051159@nixpkgs.nixlore.dev>
In-Reply-To: <23416@nixpkgs.nixlore.dev>
References: <23416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23416#issuecomment-286051159
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked better on ectd structure. Etcd moved from Godep to glide in 3.1.0 https://github.com/coreos/etcd/commit/d5900e8b63904daaf63d315d4c43fdcaaf023720#diff-dfff0a7fa1a55c8c1a4966c19f6da452 and this can cause different dependency resolving by go2nix.

But I did different experiment. Etcd commands vendor dir seems to have all commands dependencies included https://github.com/coreos/etcd/tree/v3.1.3/cmd
So instead of building all packages found in etcd repo, I explicitly set only etcd commands to build, which can be built without any external dependencies -> https://github.com/kamilchm/nixpkgs/commit/6a7fdfd6169f422ca4132fa363ac2df49a3bc85c

What stopped me from submiting it, is the `nixos/tests/etcd-cluster.nix` which reports one error. But I'm not an etcd user and don't know if it's not something that changed and can/should be configured after 3.0 -> 3.1 move. @offlinehacker could you look at it?
