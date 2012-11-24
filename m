From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify broken
Date: Sat, 24 Nov 2012 15:14:38 +0000
Message-ID: <195.c10678586@nixpkgs.nixlore.dev>
In-Reply-To: <195@nixpkgs.nixlore.dev>
References: <195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195#issuecomment-10678586
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ldd` reports that libnss3.so.1d is not found.

```
$ ldd .spotify-wrapped | grep libnss3.so.1d
$ libnss3.so.1d => not found
```

However, the spotify's Nix expression `default.nix` already sets `dontPatchElf = true`, but patchelf is called in installPhase directly.
