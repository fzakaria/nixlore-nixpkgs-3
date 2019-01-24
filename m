From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] all-packages.nix: Use pkgs ("self") instead of res (next stage super)
Date: Thu, 24 Jan 2019 11:52:28 +0000
Message-ID: <51527.c457170357@nixpkgs.nixlore.dev>
In-Reply-To: <51527@nixpkgs.nixlore.dev>
References: <51527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51527#issuecomment-457170357
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth the nbp's security proposal forbids this:
```
pkgs: super:
rec {
  ...
}
```
but it is not a case for all-packages.nix now (like @Infinisil mentioned). It is:
```
pkgs: super:
with pkgs; {
  ...
}
```
And this is fine
