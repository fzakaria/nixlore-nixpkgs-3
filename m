From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Sun, 03 Apr 2016 13:55:19 +0000
Message-ID: <14417.c204982003@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-204982003
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using `nixos-rebuild build-vm` with a configuration.nix below:
https://gist.github.com/taku0/f988cd6c0f1151f8ee89bc7aa24bdcfb

I got a strange behavior: if `GTK_IM_MODULE_FILE` is defined and `~/.uim.d/customs/custom-*` does not exist, uim crashes with the following message:

```
Error: in scm_symbol_value: unbound variable: generic-commit-key?
```

The error does not occur with `master` branch (`GTK_IM_MODULE_FILE` is not defined) or if `~/.uim.d/customs/custom-*` are created with `uim-pref-gtk`. The error occurs again if `~/.uim.d/customs/custom-*` are removed. This could be a bug of uim or Anthy. I will investigate it later if possible.
