From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim_configurable: support managing plugins in "vim packages"
Date: Wed, 15 Feb 2017 20:00:29 +0000
Message-ID: <22776.c280121895@nixpkgs.nixlore.dev>
In-Reply-To: <22776@nixpkgs.nixlore.dev>
References: <22776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22776#issuecomment-280121895
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In vim terms, what I've written creates a single package named 'nix'.  Another possible api would expose the concept of multiple packages with arbitrary names.  I don't know what people would use that for, but it could look like this instead:
```nix
vim_configurable.customize {
  vimrcConfig.packages.nixOrWhateverOtherNameYoudLike = with vimPlugins; {
    start = [ youcompleteme ];
    opt = [ elm-vim ];
  };
```

I didn't like the idea of forcing people to come up with package names when they don't seem to matter; once vim is running, packages seem to be transparent, with all of their plugins made available the same way.

Maybe `package` is a better attribute name than `packPath` though?  Unless that would lead to confusing vim packages and nix packages.
