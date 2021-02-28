From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add SRI hash support
Date: Sun, 28 Feb 2021 14:28:11 +0000
Message-ID: <79987.c787461254@nixpkgs.nixlore.dev>
In-Reply-To: <79987@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987#issuecomment-787461254
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @jtojnar. Choosing between a file hash or a NAR hash seems like more of an implementation detail of the fetcher, rather than something that always needs to be specified by the package maintainer. I think if we required maintainers to declare it explicitly, it would cause a lot of confusion, especially for beginners.

For example, this would use a file hash:
```nix
fetchurl {
  url = "https://releases.nixos.org/nix/nix-2.3.10/install";
  hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
}
```

But this would require a NAR hash:
```nix
fetchurl {
  url = "https://releases.nixos.org/nix/nix-2.3.10/install";
  executable = true;
  narHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
}
```
