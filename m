From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 15:11:25 +0000
Message-ID: <85700.c617839545@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617839545
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien A wrapper doesn't prevent a user from specifying the build dependency, it makes it more explicit, while providing a sensible default. It can be overridden as such:

```nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (texlab.override { tex = tectonic; })
  ];
}
```

This is somewhat like stdenv, which provides gcc by default, but can be configured to use another compiler. Being more explicit about the the specific TeX distribution that texlab depends on also means that if you have multiple versions installed, it will use the one that's specified, rather than the first one that texlab finds.
