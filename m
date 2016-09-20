From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler tries to write to nix store
Date: Tue, 20 Sep 2016 13:37:11 +0000
Message-ID: <18784.c248303306@nixpkgs.nixlore.dev>
In-Reply-To: <18784@nixpkgs.nixlore.dev>
References: <18784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18784#issuecomment-248303306
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, what do I do?
I created an .envrc in the directory containing my Gemfile:

``````
use nix -p ruby.devEnv
layout ruby
export GEM_HOME=$HOME/.ruby
export BUNDLE_PATH=$GEM_HOME````
``````

And run 

```
 eval "$(direnv hook zsh)"
```

and then

```
 direnv exec /run/current-system/sw/bin/bundler install --gemfile=Gemfile --local
```

but I still get the same error. What am I doing wrong?
