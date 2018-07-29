From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsemanage: fix bad meta.outputsToInstall (same as 57b9719e4cf601c617f02f59365e7218eefb9b0f)
Date: Sun, 29 Jul 2018 22:33:34 +0000
Message-ID: <44212.c408710873@nixpkgs.nixlore.dev>
In-Reply-To: <44212@nixpkgs.nixlore.dev>
References: <44212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44212#issuecomment-408710873
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yeah same at what the mirror channel script does:
```
[amine@nixos:~/src/nixpkgs]$ curl -H 'Content-type: application/json' https://hydra.nixos.org/eval/1471317/store-paths | jq '.[]' -r > /tmp/store-paths

[amine@nixos:~/src/nixpkgs]$ /nix/store/lxjq3ca9ww5xbxi4p2rajimc0cam2ymy-nixos-channel-scripts/bin/generate-programs-index /tmp/cache.sqlite /tmp/programs.sqlite http://cache.nixos.org /tmp/store-paths .
```
