From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: separate key generation into another service
Date: Wed, 19 Oct 2016 09:39:28 +0000
Message-ID: <19635.c254764090@nixpkgs.nixlore.dev>
In-Reply-To: <19635@nixpkgs.nixlore.dev>
References: <19635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19635#issuecomment-254764090
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a matter of principle, I think we should avoid creating DSA and ECDSA keys or at least have checking in place to only generate it for old version similarly to how it is done in `nixos/modules/services/networking/ssh/sshd.nix`:

``` nix
supportOldHostKeys = !versionAtLeast config.system.stateVersion "15.07";
```
