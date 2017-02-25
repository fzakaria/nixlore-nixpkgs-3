From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd lacks crypto module?
Date: Sat, 25 Feb 2017 09:53:02 +0000
Message-ID: <23166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23166
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On one of my devices, I'm not able to boot newer generations:

![img_20170224_193515](https://cloud.githubusercontent.com/assets/427866/23330190/16c7dd86-fb48-11e6-8f9c-e02ffb434971.jpg)

As it seems there is a crypto module missing in the kernel. On my other device it works, tough! I have 

```nix
boot.initrd.luks.cryptoModules = [ "aes" "sha256" "sha1" "cbc" "xts" ]
```

in my `configuration.nix".

## Technical details

* 17.03pre100896.4450327 (Gorilla)
* nix-env (Nix) 1.11.6
* "17.03pre101839.53a2baa"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23166
