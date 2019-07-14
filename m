From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: init at 6.2.1
Date: Sun, 14 Jul 2019 00:52:50 +0000
Message-ID: <64617.c511164325@nixpkgs.nixlore.dev>
In-Reply-To: <64617@nixpkgs.nixlore.dev>
References: <64617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64617#issuecomment-511164325
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get this building on darwin you just have to add

```
  buildInputs = lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
```

obviously having added `darwin` and `stdenv` to your args...
