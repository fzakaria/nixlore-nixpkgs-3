From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: support for HaskellNG
Date: Mon, 16 Mar 2015 18:21:36 +0000
Message-ID: <6786.c81852697@nixpkgs.nixlore.dev>
In-Reply-To: <6786@nixpkgs.nixlore.dev>
References: <6786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6786#issuecomment-81852697
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I use a proxy, I'm consistently seeing a different hash:

```
~/src/nixpkgs (haskellng-ghcjs) λ http_proxy=177.234.2.182:8080 wget https://downloads.haskell.org/\~ghc/7.10.1-rc3/ghc-7.10.0.20150316-src.tar.bz2
2015-03-16 14:17:41 (4.47 MB/s) - ‘ghc-7.10.0.20150316-src.tar.bz2’ saved [12101037/12101037]

~/src/nixpkgs (haskellng-ghcjs) λ nix-prefetch-url file://ghc-7.10.0.20150316-src.tar.bz2
path is ‘/nix/store/wrwn6rqr6fjxdgwprck17p5y4c58iqrs-ghc-7.10.0.20150316-src.tar.bz2’
0cqazqf90rsp2nl7pk46gki7lln9jks0h166i0bd1qsp5gc1xv13
```

For the time being, I was hoping to just manually add the file to my nix store, but now I'm not sure I can trust the file, given the different hashes.
