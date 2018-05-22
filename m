From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Tue, 22 May 2018 00:46:42 +0000
Message-ID: <40902.c390827924@nixpkgs.nixlore.dev>
In-Reply-To: <40902@nixpkgs.nixlore.dev>
References: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902#issuecomment-390827924
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you let me know if those look correct?

No, this would only work for NixOS system-wide config, not for Nix on Darwin. It should be:

```sh
$ nix-env -iA nixpkgs.wireguard-go nixpkgs.wireguard-tools
```

That said, please add just this and I'll fix the package right away (i.e. by adding missing dependency):

```sh
$ nix-env -iA nixpkgs.wireguard-tools
```
