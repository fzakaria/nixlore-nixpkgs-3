From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cockatrice
Date: Sat, 14 Mar 2015 10:29:28 +0000
Message-ID: <6801.c80285383@nixpkgs.nixlore.dev>
In-Reply-To: <6801@nixpkgs.nixlore.dev>
References: <6801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6801#issuecomment-80285383
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga yes, I did:

```
sweater@brainstorm ~/nix 
λ export NIX_PATH="nixpkgs=$NIXPKGS:$NIXPKGS"
sweater@brainstorm ~/nix 
λ nix-shell $NIXPKGS --option build-use-chroot true --option use-binary-caches false --pure -p cockatrice
[nix-shell:~/nix]$ cockatrice 
14933 cards in 175 sets loaded 
loadCardDatabase(): Status =  0 
main(): starting main program
main(): SoundEngine constructor finished
main(): MainWindow constructor finished
main(): ui.show() finished
Attempting auto-connect... 
Cannot open file ':/resources/countries/uk.svg', because: Unknown error
```

![Everything works](http://i.imgur.com/nk1CKs6.png)

Everything works. I will change qt4; rename the derivation; then alter the history of my branch. 
Hopefully, in this PR it will get reflected w/o closing it and re-opening.
