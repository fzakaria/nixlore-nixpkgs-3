From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Bump jedi versions (and its dependency parso)
Date: Mon, 27 Apr 2020 09:53:26 +0000
Message-ID: <86073.c619869858@nixpkgs.nixlore.dev>
In-Reply-To: <86073@nixpkgs.nixlore.dev>
References: <86073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86073#issuecomment-619869858
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there's no need to downgrade `coc-python`. The `master` branch of `nixpkgs` tracks `coc-python 1.2.9`, which is released in Feb. This version only requires `jedi >= 0.13.0`:

```python
pythonFiles/completion.py:    digits = jedi.__version__.split('.')
pythonFiles/completion.py:         raise RuntimeError('Jedi version %s too old, requires >= 0.13.0' % (jedi.__version__))
```

I was having problem because I use `vim-plug` to manage my vim plugins, not `nix`.
