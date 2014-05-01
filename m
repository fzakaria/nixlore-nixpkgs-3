From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ledger expression, add myself as a maintainer
Date: Thu, 01 May 2014 10:57:37 +0000
Message-ID: <2305.c41899767@nixpkgs.nixlore.dev>
In-Reply-To: <2305@nixpkgs.nixlore.dev>
References: <2305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2305#issuecomment-41899767
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, the 3.0 build says:

```
# Skip byte-compiling of emacs-lisp files because this is currently
# broken in ledger...
postInstall = ''
  mkdir -p $out/share/emacs/site-lisp/
  cp -v "$src/lisp/"*.el $out/share/emacs/site-lisp/
'';
```

Is that still accurate?
