From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-scripts-2016 scripts she bang are not patched: make sandboxed build failed
Date: Wed, 10 Jan 2018 13:37:29 +0000
Message-ID: <31482.c356604222@nixpkgs.nixlore.dev>
In-Reply-To: <31482@nixpkgs.nixlore.dev>
References: <31482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31482#issuecomment-356604222
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, using the linked MWE works fine for me.  I notice `slides.aux` above--can you post a new MWE that demonstrates the issue?

-----

Actually, ha!
I found this in my one of my own local repositories for my slides (I notice `slides.aux` in your first post):

```
    # This shouldn't be needed, but 'rungs.tlu' wants this, triggered when tried to include eps
    inherit (pkgs.texlive) collection-luatex;
```

So, that should at least give you a reasonable workaround; it was enough to point me to the problem.

I'll be submitting a PR to address this shortly.
