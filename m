From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Fri, 25 Oct 2019 15:02:37 +0000
Message-ID: <71976.c546390545@nixpkgs.nixlore.dev>
In-Reply-To: <71976@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#issuecomment-546390545
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jD91mZM2 My guess is that this error is occurring because you are trying to "import-from-derivation".

Unfortunately hydra (and I guess ofborg) doesn't allow you to import nix-files from a derivation:

```console
$ git checkout master
$ git pull
...
$ sudo nix-build -A powerline-rs --option allow-import-from-derivation false
/nix/store/dsak335rb6ydiq0ywhbira4cmga3w9nf-powerline-rs-0.1.9
$ hub checkout https://github.com/NixOS/nixpkgs/pull/71976
$ sudo nix-build -A powerline-rs --option allow-import-from-derivation false
error: attempted to realize '/nix/store/q4vr5gridmdnwa1bx8k98d7hhvfwn4y6-source.drv!out' during evaluation but 'allow-import-from-derivation' is false
```
