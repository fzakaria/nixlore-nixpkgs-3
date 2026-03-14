From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Sat, 14 Mar 2026 20:58:56 +0000
Message-ID: <18995.c4061380978@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-4061380978
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with

```
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
```

Workaround is to add to the derivation:

```
    NIX_ENFORCE_NO_NATIVE = false;
```

So now I have this in all my shell nix files:

```
    hardeningDisable = [ "all" ];
    NIX_ENFORCE_NO_NATIVE = false;
```
