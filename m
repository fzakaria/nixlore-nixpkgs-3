From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Mon, 23 Sep 2019 21:15:44 +0000
Message-ID: <69318.c534288020@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534288020
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce editor being set by `export EDITOR = [ ]`.
On d484f2b7fc0834a068e8ace851faa449a03963f5 enabling `defaultEditor = true;`
`EDITOR` has this value
```
[root@nixos:~]# echo $EDITOR 
/nix/store/mh7gvr9apx0vzyk4mgxxfs8dfk8h3hs8-emacseditor/bin/emacseditor
```

I've actually used `mkIf` to fix a bug like that https://github.com/NixOS/nixpkgs/commit/64b4a24047eb681730da1cb89eae01ff48bd8369
