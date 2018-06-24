From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There should be an easy method to add extra kernel config in your configuration.nix file.
Date: Sun, 24 Jun 2018 15:23:08 +0000
Message-ID: <20187.c399764560@nixpkgs.nixlore.dev>
In-Reply-To: <20187@nixpkgs.nixlore.dev>
References: <20187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20187#issuecomment-399764560
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure where to find the nixpkgs doc but I wrote some doc on how to pass extra args, excerpt from my overlay:
```
  my_lenovo_kernel = prev.linux_latest.override({
    extraConfig = bpfConfig + net9pConfig + mininetConfig + ''
      OPENVSWITCH m
    '' ;
  });
```
I don't think you can disable default args without writing your own full config but that should change with https://github.com/NixOS/nixpkgs/pull/41393
