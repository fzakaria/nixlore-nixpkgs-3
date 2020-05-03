From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sun, 03 May 2020 10:04:02 +0000
Message-ID: <86459.c623085308@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-623085308
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably at some point I will settle down with some set of fonts after I don't do any development work that involves trying out different fonts. But anyway, as I said, I figured out already a workaround which makes each font independent:

```
fonts = [
    ...
    (nerdfonts.override {fonts = ["Noto"];})
    (nerdfonts.override {fonts = ["Iosevka"];})
    ...
];
```

It just took me some time to figure this out, so I thought it'd be worth making it simpler for other users. I can live with this for sure, no problem. Sometimes it's the small glitches that annoy the most, that's why I thought the attribute set approach would have value for other users, especially non-advanced users (see the points 1-6 in my previous comment).

But ok, I'll work on something else, and won't spend time on this anymore. Feel free to close this (or merge if the current state was anyway ok).
