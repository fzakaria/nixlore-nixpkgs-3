From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override haskellPackages.binary
Date: Sun, 15 Oct 2017 11:52:20 +0000
Message-ID: <30355.c336706403@nixpkgs.nixlore.dev>
In-Reply-To: <30355@nixpkgs.nixlore.dev>
References: <30355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30355#issuecomment-336706403
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though this does seem to work...
```nix
with (import <nixpkgs> {}); (haskellPackages.override { overrides = self: super: { containers = haskellPackages.callHackage "binary" "0.8.5.1" {}; }; }).containers
```
