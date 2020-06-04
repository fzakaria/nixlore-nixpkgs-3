From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 17.5.327 -> 18.0.391
Date: Thu, 04 Jun 2020 12:30:55 +0000
Message-ID: <81113.c638817569@nixpkgs.nixlore.dev>
In-Reply-To: <81113@nixpkgs.nixlore.dev>
References: <81113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81113#issuecomment-638817569
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emptyflask that hash is good for the updated version, so I've bumped it again. This PR removes the custom message for `requireFile`, so we end up with the default:

```
  Unfortunately, we cannot download file houdini-18.0.460-linux_x86_64_gcc6.3.tar.gz automatically.
  Please go to https://www.sidefx.com to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 houdini-18.0.460-linux_x86_64_gcc6.3.tar.gz
  or
    nix-prefetch-url --type sha256 file:///path/to/houdini-18.0.460-linux_x86_64_gcc6.3.tar.gz
```

Does that seem suitable? It suggests your option and also an alternative using `nix-store`.
