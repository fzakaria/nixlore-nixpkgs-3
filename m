From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hyperlinkSource = false` doesn't seem to be working
Date: Sun, 24 Jan 2016 13:10:28 +0000
Message-ID: <12567.c174296681@nixpkgs.nixlore.dev>
In-Reply-To: <12567@nixpkgs.nixlore.dev>
References: <12567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12567#issuecomment-174296681
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you're expecting, but `hyperlinkSource = false` does not mean "don't build hscolour". It means "don't _run_ hscolour". If you want to avoid building that particular program, then you must replace the default version of mkDerivation with:

```
mkDerivation.override { hscolour = null; }
```

About your second question: we cannot use the default version of hscolour in this context because that would create an inifinite recursion.
