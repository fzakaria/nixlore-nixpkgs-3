From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 20:30:04 +0000
Message-ID: <544657.r6565750007@nixpkgs.nixlore.dev>
In-Reply-To: <544657@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#pullrequestreview-6565750007
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I honestly don’t know where to begin without losing my mind. I’ll start with the 
## The positives:
- the NixOS modules are fine
- the patch files are fine
- the tests are fine
- the release note entries are fine

## Now the negatives (Oh man... XD)
Your package declarations are a disaster. You can’t just go around overwriting existing packages to create new ones! Who told you that’s how it’s done? It’s enough to drive someone crazy—this is completely unacceptable. Please, please, please—never, ever, ever do this again.

Okay, look (I’m really trying to keep my cool here): whenever you create new packages, you need to familiarize yourself with the relevant language framework first. Please make sure to do that next time. For now, we’ll leave it as is:

Both of your packages, `scroll` and `scroll-unwrapped`, begin with:

```nix
stdenv.mkDerivation (finalAttrs: {
```
and ending with:
```nix
})
```
Please give that a try first; by the time you’ve managed to get it sorted, I’m sure I’ll have composed myself again. Then we can continue. A few more links to help you get up to speed:
- [nix-pill for `stenv`](https://nixos.org/guides/nix-pills/19-fundamentals-of-stdenv.html)
- [stenv entry in the manual](https://nixos.org/manual/nixpkgs/stable/) !!!! please read thag!!!!
- [nix packager guide](https://releases.nixos.org/nix/nix-1.8/manual.pdf)
- [quickstart guide](https://pavluk.org/blog/2023/05/30/nix_packaging.html)
