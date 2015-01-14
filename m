From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document use of Haskell packages in Nix(OS)
Date: Wed, 14 Jan 2015 11:23:09 +0000
Message-ID: <4941.c69902889@nixpkgs.nixlore.dev>
In-Reply-To: <4941@nixpkgs.nixlore.dev>
References: <4941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4941#issuecomment-69902889
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's worth keeping in mind then.

About haskell-mode, I'm actually using it inside `nix-shell` - recent versions have direct support for `nix-shell`. I have the following:

``` emacs
 '(haskell-process-type (quote cabal-repl))
 '(haskell-process-wrapper-function
   (lambda
     (argv)
     (append
      (list "nix-shell" "-I" "." "--command")
      (list
       (mapconcat
        (quote identity)
        argv " ")))))
```

That runs `cabal-repl` inside a `nix-shell`.
