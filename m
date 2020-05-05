From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duosec: fix module [20.03]
Date: Tue, 05 May 2020 22:01:40 +0000
Message-ID: <87006.c624329927@nixpkgs.nixlore.dev>
In-Reply-To: <87006@nixpkgs.nixlore.dev>
References: <87006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87006#issuecomment-624329927
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reanimus as long as you only use this on a single user machine with either an encrypted drive (or physically secure) you shouldn't need to worry too much... but in any other scenario see https://nixos.org/nixos/manual/index.html#sec-replace-modules

Specifically:
```
imports = [ <nixos-unstable/nixos/modules/security/duosec.nix> ];
disabledModules = [ "modules/security/duosec.nix" ];
```
Regardless... can I get you to test this so I can merge? :smile:
