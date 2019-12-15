From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 15 Dec 2019 04:10:53 +0000
Message-ID: <75680.r332242118@nixpkgs.nixlore.dev>
In-Reply-To: <75680@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#pullrequestreview-332242118
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@jtojnar and I discussed how it's pretty terrible this needs an old spidermonkey version.
Let's not readd it globally. Please move that expression into the `cjs` directory and do

```
let 
  
  # https://github.com/linuxmint/cjs/issues/80
  spidermonkey_52 = callPackage ./spidermonkey_52.nix {};

in
```
