From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _3mux: 0.2.0 -> 1.0.1
Date: Wed, 29 Apr 2020 19:59:16 +0000
Message-ID: <86309.c621430716@nixpkgs.nixlore.dev>
In-Reply-To: <86309@nixpkgs.nixlore.dev>
References: <86309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86309#issuecomment-621430716
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind adding the following, based on the way [gotools removes an unneeded module](https://github.com/NixOS/nixpkgs/blob/2bba291913d19ad31e35988783f4e5f2089b9ddb/pkgs/development/tools/gotools/default.nix#L14-L22)?

```
  postPatch = ''
    rm -rf fuzz
  '';
```
