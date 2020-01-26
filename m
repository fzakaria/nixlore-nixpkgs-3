From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mwic: 0.7.7 -> 0.7.8
Date: Sun, 26 Jan 2020 00:34:06 +0000
Message-ID: <78234.r348352543@nixpkgs.nixlore.dev>
In-Reply-To: <78234@nixpkgs.nixlore.dev>
References: <78234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78234#pullrequestreview-348352543
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Running `mwic` without arguments fails. It seems this package has issues in the stable channel (pyenchant related? https://github.com/NixOS/nixpkgs/issues/53108) too. And it's still not working in this version either (complaining about missing dictionary, different error).

@matthiasbeyer
```Traceback (most recent call last):
  File "/nix/store/rfqchmsdxfr42ymm6qqh9y9d6rhbr8nr-mwic-0.7.8/bin/mwic", line 33, in <module>
    lib.cli.main()
  File "/nix/store/rfqchmsdxfr42ymm6qqh9y9d6rhbr8nr-mwic-0.7.8/share/mwic/lib/cli.py", line 120, in main
    dictionary = enchant.Dict(options.language)
  File "/nix/store/ppqc8i224m2z0djvy6vkchqwky5sw5fx-python3.7-pyenchant-2.0.0/lib/python3.7/site-packages/enchant/__init__.py", line 562, in __init__
    _EnchantObject.__init__(self)
  File "/nix/store/ppqc8i224m2z0djvy6vkchqwky5sw5fx-python3.7-pyenchant-2.0.0/lib/python3.7/site-packages/enchant/__init__.py", line 168, in __init__
    self._init_this()
  File "/nix/store/ppqc8i224m2z0djvy6vkchqwky5sw5fx-python3.7-pyenchant-2.0.0/lib/python3.7/site-packages/enchant/__init__.py", line 569, in _init_this
    this = self._broker._request_dict_data(self.tag)
  File "/nix/store/ppqc8i224m2z0djvy6vkchqwky5sw5fx-python3.7-pyenchant-2.0.0/lib/python3.7/site-packages/enchant/__init__.py", line 310, in _request_dict_data
    self._raise_error(eStr % (tag,),DictNotFoundError)
  File "/nix/store/ppqc8i224m2z0djvy6vkchqwky5sw5fx-python3.7-pyenchant-2.0.0/lib/python3.7/site-packages/enchant/__init__.py", line 258, in _raise_error
    raise eclass(default)
enchant.errors.DictNotFoundError: Dictionary for language 'en' could not be found
```
