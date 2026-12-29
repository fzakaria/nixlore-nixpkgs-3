From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretls: drop
Date: Tue, 29 Dec 2026 01:52:49 +0000
Message-ID: <608741.rc5080932854@nixpkgs.nixlore.dev>
In-Reply-To: <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev> <608741.patch.b8c97223e32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741#discussion_r5080932854
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229015249.IeQ-wi91MWXAi229Cx0TSCWqFGwct39dUq0QaKaicTw@z>

> diff --git a/pkgs/by-name/ca/catgirl/package.nix b/pkgs/by-name/ca/catgirl/package.nix

```suggestion
  # is the "out" output of libressl in our case (where the libraries are
  # installed), so we need to fix this up.
  postConfigure = ''
    substituteInPlace config.mk --replace-fail \
      "$($PKG_CONFIG --variable exec_prefix openssl)" \
      "${lib.getBin libressl}"
```
libressl can be used here
