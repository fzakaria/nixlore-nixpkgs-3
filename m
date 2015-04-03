From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use libvpx-git on Darwin
Date: Fri, 03 Apr 2015 17:56:30 +0000
Message-ID: <7156.c89375187@nixpkgs.nixlore.dev>
In-Reply-To: <7156@nixpkgs.nixlore.dev>
References: <7156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7156#issuecomment-89375187
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt `overrideCC` should do it, specifically, in all-packages you'll want to write something like

```
  libvpx = callPackage ... {
    stdenv = if stdenv.isDarwin then overrideCC stdenv clang_35 else stdenv;
  }
```
