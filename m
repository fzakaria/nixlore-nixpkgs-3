From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sat, 18 Apr 2020 16:29:24 +0000
Message-ID: <83474.c615899237@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-615899237
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, they're not interleaved in the logical git order:

```
emily@renko ~/s/nixpkgs (add-acme-dns)> git log --oneline
b4ffcb559f1 (HEAD -> add-acme-dns, origin/add-acme-dns) nixos/acme-dns: init
56cf244e319 acme-dns: init at 0.8
7cc9da0af6b nixos/acme: add acme-dns client integration
21f183a3fe4 nixos/tests/common/acme: don't set nameservers for client
e6d5e83cf10 nixos/tests/common/acme: enable Pebble strict mode
695fd78ac45 nixos/tests/acme: use CAP_NET_BIND_SERVICE
d0f04c1623a nixos/tests/acme: use *.test domains
352e30df8a3 nixos/tests/acme: don't restrict to x86_64
6285d5eabda pebble: v2.2.2 -> v2.3.0
```

GitHub is just really bad at handling rebases, since it always sorts by the commit date. I'll try to open a separate PR today, though.
