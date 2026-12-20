From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: fix build on x86_64-netbsd
Date: Sun, 20 Dec 2026 01:53:57 +0000
Message-ID: <602357.rc4990913168@nixpkgs.nixlore.dev>
In-Reply-To: <602357.patch.8c5120ff6425@nixpkgs.nixlore.dev>
References: <602357@nixpkgs.nixlore.dev> <602357.patch.8c5120ff6425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602357#discussion_r4990913168
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220015357.f_l8JflQVM0Ft7gyyJCNQHyHWQ2KZrSWaT3wlyAtDa8@z>

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix

```suggestion
    + lib.optionalString stdenv.cc.isClang ''
      -std=c23
    ''
    # Bash's config.h.in omits _GL_INLINE, which bundled gettext needs.
    + lib.optionalString stdenv.hostPlatform.isNetBSD ''
      -D_GL_INLINE=inline
    '';
```

_Assisted-by: Codex (GPT-6.3-Astra)_
