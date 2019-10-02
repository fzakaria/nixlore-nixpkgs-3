From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix barbly
Date: Wed, 02 Oct 2019 15:12:35 +0000
Message-ID: <70222.c537540139@nixpkgs.nixlore.dev>
In-Reply-To: <70222@nixpkgs.nixlore.dev>
References: <70222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70222#issuecomment-537540139
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luke-clifton Sorry if you already know this, but in order to test this locally you can just build with `allowBroken`:

```console
$ nix-build /some/path/to/nixpkgs/with/this/PR/checked/out/ -A haskellPackages.barbly --arg config '{allowBroken=true;}'
...
/nix/store/wbxvpgkzmqqcavy96cvmh673b0pag2yf-barbly-0.1.0.0
```
