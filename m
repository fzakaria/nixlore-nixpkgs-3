From: "krey" <krey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild error: opening lock file ... File name too long
Date: Sat, 14 Apr 2018 17:11:30 +0000
Message-ID: <38922.c381344325@nixpkgs.nixlore.dev>
In-Reply-To: <38922@nixpkgs.nixlore.dev>
References: <38922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38922#issuecomment-381344325
X-GitHub-Login: krey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was caused by my completely mangled `NIX_PATH`

```
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/nix/store/fvdkrmzgn9apjf1z079766a8a9im33jy-rvf6flsvmmzzjzb69fc80d8h42g3ga4b-zimm95lbi9f2cigmqzjmd275n83ppb7g-dy9zi1w3qsg7v6a14y6q1fgb58n1v56l-rg7fv8cjiyp0k4ddfqd85n36d1qv5r9v-wmn7w31gghf5v58bqbafw48vg67sm3wc-c41ild29k0zqflvhd8gfyw75sbixl6wb-cfg:/nix/var/nix/profiles/per-user/root/channels:nixpkgs-overlays=/nix/store/fvdkrmzgn9apjf1z079766a8a9im33jy-rvf6flsvmmzzjzb69fc80d8h42g3ga4b-zimm95lbi9f2cigmqzjmd275n83ppb7g-dy9zi1w3qsg7v6a14y6q1fgb58n1v56l-rg7fv8cjiyp0k4ddfqd85n36d1qv5r9v-wmn7w31gghf5v58bqbafw48vg67sm3wc-c41ild29k0zqflvhd8gfyw75sbixl6wb-cfg/overlays
```
