From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Fri, 09 Feb 2018 16:26:42 +0000
Message-ID: <34420.r95475367@nixpkgs.nixlore.dev>
In-Reply-To: <34420@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#pullrequestreview-95475367
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work!

I did some minor tweaks to make your PR work on Darwin, here's the hello world output:
```
[nix-shell:~]$ ipython --quick
Python 3.6.4 (default, Jan 17 2018, 00:49:01) 
Type 'copyright', 'credits' or 'license' for more information
IPython 6.2.1 -- An enhanced Interactive Python. Type '?' for help.

In [1]: import tensorflow as tf
/nix/store/wc4m3g4grivhy26sdck44jxwkvz1j17n-python3-3.6.4/lib/python3.6/importlib/_bootstrap.py:219: RuntimeWarning: compiletime version 3.5 of module 'tensorflow.python.framework.fast_tensor_util' does not match runtime version 3.6
  return f(*args, **kwds)

In [2]: hello = tf.constant('Hello, TensorFlow!')

In [3]: sess = tf.Session()
2018-02-09 18:21:45.788566: I tensorflow/core/platform/cpu_feature_guard.cc:137] Your CPU supports instructions that this TensorFlow binary was not compiled to use: SSE4.1 SSE4.2 AVX AVX2 FMA

In [4]: print(sess.run(hello))
b'Hello, TensorFlow!'

```
The [word2vec_basic](https://github.com/tensorflow/tensorflow/blob/r1.4/tensorflow/examples/tutorials/word2vec/word2vec_basic.py) example seems to work well too.

Tensorboard seems to be broken though:
```
[nix-shell:~]$ tensorboard
Traceback (most recent call last):
  File "/nix/store/jvckx7illg4s3y64443swlgbsmv0n1w6-python3.6-tensorflow-1.4.1/bin/.tensorboard-wrapped", line 8, in <module>
    from tensorboard.main import main
ModuleNotFoundError: No module named 'tensorboard'
```
