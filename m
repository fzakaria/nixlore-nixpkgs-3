From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: TEXMFLOCAL should not point to TEXMFDIST
Date: Sun, 24 Mar 2019 10:20:46 +0000
Message-ID: <58026.c475945675@nixpkgs.nixlore.dev>
In-Reply-To: <58026@nixpkgs.nixlore.dev>
References: <58026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58026#issuecomment-475945675
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl First of all thank you for taking such a careful look at my code snippet. I really appreciate it!

First, yes, I sneak out and later sneak updmap.cfg back in. I do think that there are no adverse side-effects from not deleting updmap.cfg in texlive.combine. I will submit a PR to remove it.

This will minimize my postBuild override to just:
```
updmap --sys --syncwithtrees --force #  I am not sure if this is necessary still.
updmap --sys --enable MinionPro.map --enable MyriadPro.map
updmap --sys
```
That looks much cleaner :)

As there is no real "hooks" functionality in our texlive package derivation, it seems to be a good idea to optimistically merge (by concatenation) separate updmap.cfg snippets. I will file a separate issue to discuss this.
