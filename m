From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vym: 2.6.11 -> 2.7.0
Date: Sun, 17 Nov 2019 16:43:48 +0000
Message-ID: <73483.c554763875@nixpkgs.nixlore.dev>
In-Reply-To: <73483@nixpkgs.nixlore.dev>
References: <73483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73483#issuecomment-554763875
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add also `wrapQtAppsHook` in `nativeBuildInputs` or the executable probably won't run properly. The underlying issue is described in [this manual section](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt).

No need for worrying about wrapping ourselves, that's why this uses mkDerivation from the qt set.

From the manual you linked:

> . If you cannot use mkDerivation or mkDerivationWith above, include wrapQtAppsHook 

---

On the other hand,

> Also bear in mind that version 2.7.1 of vym is not intended to be stable at the moment.

That's good to know, and we should probably use the version upstream marks ready and stable :).

If you don't mind, can you link or point me to where they say 2.7.1 isn't ready? Sorry for missing it!

On a whim checked repology.org stats and looks like I'm not the only one who missed the memo: 
https://repology.org/projects/?search=vym
(2.7.1 is packaged by a number of distributions, most popular version depending on how you count it).  So a PSA might be in order depending what we end up using :).
