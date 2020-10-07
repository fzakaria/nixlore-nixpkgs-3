From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to "determined the impact on package closure size"
Date: Wed, 07 Oct 2020 04:07:12 +0000
Message-ID: <51368.c704678563@nixpkgs.nixlore.dev>
In-Reply-To: <51368@nixpkgs.nixlore.dev>
References: <51368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51368#issuecomment-704678563
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak you might like this shell function which I have in my home-manager zshrc

```bash
# Figure out the closure size for a certain package
# ex. nix-closure-size $(which exa)
nix-closure-size() {
  nix-store -q --size $(nix-store -qR $(readlink -e $1) ) | \
  awk '{ a+=$1 } END { print a }' | \
  /nix/store/cc64vcf0g3l5ck0c5pfwflcacb8x7i4d-coreutils-8.31/bin/numfmt --to=iec-i
}
```

```bash
❯ nix-closure-size $(which exa)
34Mi
```
