From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler tries to write to nix store
Date: Tue, 20 Sep 2016 13:09:01 +0000
Message-ID: <18784.c248296294@nixpkgs.nixlore.dev>
In-Reply-To: <18784@nixpkgs.nixlore.dev>
References: <18784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18784#issuecomment-248296294
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use direnv from @zimbatm with the following settings in my .envrc to solve this problem:

```
use nix -p ruby.devEnv
layout ruby
export BUNDLE_PATH=$GEM_HOME
```

So basically using BUNDLE_PATH, solves the problem.
