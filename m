From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Sun, 29 Apr 2018 19:45:09 +0000
Message-ID: <39625.c385276252@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385276252
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a (previously existing) bug in `top-level/all-packages.nix`:
```
hplipWithPlugin_3_16_11 = hplip.override { withPlugin = true; };
```
is wrong, it should be 
```
hplipWithPlugin_3_16_11 = hplip_3_16_11.override { withPlugin = true; };
```

@bgamari can you please fix that as well so we can get this merged?
