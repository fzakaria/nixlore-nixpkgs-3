From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomachine-client hash mismatch
Date: Thu, 14 May 2020 08:43:31 +0000
Message-ID: <80577.c628488287@nixpkgs.nixlore.dev>
In-Reply-To: <80577@nixpkgs.nixlore.dev>
References: <80577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80577#issuecomment-628488287
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a PR to upgrade `nomachine-client`: https://github.com/NixOS/nixpkgs/pull/87797

I added this to my `confiuration.nix` and it seems to be working for me:

```
  nixpkgs.overlays = [
    (self: super: {
      nomachine-client = (import (builtins.fetchTarball {
        url =
          "https://github.com/plumelo/nixpkgs/archive/feature/nomachine-client-6.10.12.tar.gz";
        sha256 = "0i881bzwagp4p36y51q97d6fdn74d0rzy1r3n5j59yy5qdanrhy0";
      }) { config = { allowUnfree = true; }; }).nomachine-client;
    })
  ];
```
