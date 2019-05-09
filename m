From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] tensorflow-tensorboard requires tensorflow python module to be importable
Date: Thu, 09 May 2019 05:27:37 +0000
Message-ID: <61173.c490748896@nixpkgs.nixlore.dev>
In-Reply-To: <61173@nixpkgs.nixlore.dev>
References: <61173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61173#issuecomment-490748896
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to get `tensorboard` CLI executable executed by a custom script as long as you use `propagatedBuildInputs` with `python.pkgs.tensorflow`. However if you are able to run it, the `tensorboard` script ends up reporting with:
```
Traceback (most recent call last):
  File "/nix/store/4hpsjw1a9yvw2skx5kjjc0kp3lqy57ad-python3.6-tensorflow-tensorboard-1.13.0/bin/.tensorboard-wrapped", line 7, in <module>
    from tensorboard.main import run_main
  File "/nix/store/4hpsjw1a9yvw2skx5kjjc0kp3lqy57ad-python3.6-tensorflow-tensorboard-1.13.0/lib/python3.6/site-packages/tensorboard/main.py", line 42, in <module>
    import tensorflow as tf  # pylint: disable=unused-import
ModuleNotFoundError: No module named 'tensorflow'
```
This looks like its a bug in the `tensorflow-tensorboard` expression itself. It is a dependency of `tensorflow` expression, but when used transitively, it is not able to find the `tensorflow` Python module.

---

Logically it makes sense that `tensorboard` should be dependent on `tensorflow`, so that way if I depend on `tensorboard`, then `tensorboard` CLI call should succeed. Right now however, it's made that `tensorboard` is sort of a "peer" dependency on `tensorflow`. In fact, by itself `pythonPackages.tensorflow-tensorboard` doesn't work at all. You have to instead get `pythonPackages.tensorflow` and that brings in `pythonPackages.tensorflow-tensorboard`.

But this ends up failing because when we try to use the `tensorboard` CLI transitively at runtime by relying on the `pythonPackages.tensorboard` package, it just fails to find the module.

**I suggest that `tensorboard-tensorflow` should actually depend on the `tensorflow` package. And it should be an independent package from `tensorflow`. I'm not sure whether this would create a cyclic dependency issue. It can be a good idea to separate these anyway. So `tensorflow` does not automatically bring in `tensorflow-tensorboard`, and instead `tensorflow-tensorboard` is an "extension package" you have to explicitly bring in.**
