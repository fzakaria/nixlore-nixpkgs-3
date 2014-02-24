From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Mon, 24 Feb 2014 13:30:40 +0000
Message-ID: <1187.c35885876@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-35885876
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fread2281 From the user perspective, if you're running a non-grsecurity kernel you shouldn't notice any difference, i.e. everything should continue to work fine. But if you're running a grsec kernel, it makes the system much more usable (for example, a basic XFCE desktop + Chromium + Firefox works) but it doesn't fix all issues yet. For instance, emacs doesn't build yet and I believe most KDE apps run fine but the full KDE desktop doesn't start yet. These issues can be incrementally fixed over time once this gets merged.

From a development perspective, I'm working on doing what @edolstra suggested, namely, converting the `paxmark` function from Nix to an stdenv setup hook. This will slightly simplify some of the derivations, I think, because if the derivation uses a build script there won't be a need to pass a variable from the derivation down to the build script.

When this is done (which I hope today) and I finish testing (which I hope in the next few days, as it takes a while to rebuild my whole OS) I was hoping @vcunat could look into the mesa issue, as I'm not very familiar with it.

These are the only remaining issues left that I know of.
