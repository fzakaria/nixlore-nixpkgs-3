From: "memoricide" <memoricide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir: mix wrapper doesn't play well with ``iex -S mix``
Date: Thu, 05 Jun 2014 02:09:47 +0000
Message-ID: <2830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2830
X-GitHub-Login: memoricide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We sometimes run dev. environments with `iex -S mix`. Having mix wrapped like this:

```
#! /nix/store/p0vd3ydvxplbpjffkpblwj5dahcmp9ri-bash-4.2-p45/bin/bash -e
export PATH=/nix/store/ywikyjybzr8xa884173kq9h03h8knfmm-erlang-17.0/bin:/nix/store/xdswdgz11w9lm9n9bzb6spl7dj45s2x2-coreutils-8.21/bin${PATH:+:}$PATH
exec /nix/store/5rbnzw532hwghfdkc0kayxxk7gd6wrpm-elixir-0.13.2/bin/.mix-wrapped "${extraFlagsArray[@]}" "$@"
```

we get the following result when we run `iex -S mix`:

```
[nix-shell:~/nix-shells/elixir-bug]$ iex -S mix
Erlang/OTP 17 [erts-6.0] [source] [64-bit] [smp:4:4] [async-threads:10] [hipe] [kernel-poll:false]

** (SyntaxError) /nix/store/5rbnzw532hwghfdkc0kayxxk7gd6wrpm-elixir-0.13.2/bin/mix:2: invalid token: ${PATH:+:}$PATH
    (elixir) lib/code.ex:303: Code.require_file/2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2830
