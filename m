From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Sat, 04 Apr 2020 18:22:23 +0000
Message-ID: <84008.c609069481@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-609069481
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix tracks runtime closures, and does that per output. Even if you'd add libreoffice to `buildInputs`, if there's no reference in the "binary output", it wouldn't be downloaded if you'd donwload it from the cache (it however would be downloaded if you want to build it by yourself).

For this specific package, there's a single reference to `emacs` in the `$out` output:

```
nix why-depends -a /nix/store/d2zz5rkh9rdf6fqjbpx1mfdzzl6n7ghj-notmuch-0.29.3 /nix/store/1rx6bbd0fcw7h0shz1drrhza1flpvh0w-emacs-26.3
/nix/store/d2zz5rkh9rdf6fqjbpx1mfdzzl6n7ghj-notmuch-0.29.3
╚═══bin/notmuch-emacs-mua: …}".}..EMACS=${EMACS:-/nix/store/1rx6bbd0fcw7h0shz1drrhza1flpvh0w-emacs-26.3/bin/emacs}.EMACSCLIE…
    => /nix/store/1rx6bbd0fcw7h0shz1drrhza1flpvh0w-emacs-26.3
```

if `$out/bin/notmuch-emacs-mua` would be moved to another output, it wouldn't be downloaded if you would only download the `out` output from the binary cache.

I'm not exactly sure on how emacs integrates with notmuch works, and if moving `bin/notmuch-emacs-mua` would break emacs. spawning @tazjin and @andir  on that ;-)
