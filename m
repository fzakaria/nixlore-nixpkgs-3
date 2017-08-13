From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 15:42:13 +0000
Message-ID: <28228.c322049401@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322049401
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I found it very surprising that `overlays.nix` didn't already exist, because it seemed very natural to me to want to specify my overlays declaratively, like `config.nix`. Otherwise the symmetry between the two is very straightforward, and makes me expect a simple file next to `config.nix`.

While I don't like the idea of actually putting the `overlays.nix` file in the `overlays` directory, I do think that *merging* the two sounds plausible. I think it would be reasonable to concatenate:
- `<nixpkgs-overlays>`
- `overlays.nix`
- The overlays in `overlays`
in that order, since that corresponds to roughly the precedence I'd expect (global -> declarative -> imperative). I notice that you discussed this a bit already https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-276750798.

(Maybe we could merge the attribute sets for the various sources of `config.nix` too.)

If we did that, then I think this PR would look very similar to your suggestion of putting `overlays.nix` inside the `overlays` directory, except with more control over ordering (it makes more sense for the declarative overlays to go before all the imperative ones, rather than just before those that come after 'o'!).

I also note that nix files that evaluate to lists are going to be awkward for tools no matter where they are - in your alternate suggestion, what does the tool do with such a file in `overlays`? It seems just as stuck as if it were in `overlays.nix`.
