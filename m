From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow1.3 dependencies
Date: Thu, 24 Aug 2017 12:17:49 +0000
Message-ID: <28530.c324618594@nixpkgs.nixlore.dev>
In-Reply-To: <28530@nixpkgs.nixlore.dev>
References: <28530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28530#issuecomment-324618594
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the circular dependency: tensorflow and tensorboard are provided as wheels. I found a workaround though: one can supply `--no-deps` to `pip`. Then it won't check the dependencies at install time.

But then again, I cannot install both tensorflow and tensorboard because of the following collision:
```
 /nix/store/wbw4k3ih95qix8fqrwv35c32s54laj51-python3.5-tensorflow-1.3.0/lib/python3.5/site-packages/external/__pycache__/__init__.cpython-35.pyc' and
/nix/store/glc905np5xqpj5pfy0mph12ihxmvrwiv-python3.5-tensorflow_tensorboard-0.1.4/lib/python3.5/site-packages/external/__pycache__/__init__.cpython-35.pyc
```

Tensorflow is still usable without tensorboard, so I would propose to not install tensorboard for the time being.
