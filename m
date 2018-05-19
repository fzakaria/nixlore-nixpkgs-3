From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geojson: init at 2.3.0
Date: Sat, 19 May 2018 09:52:21 +0000
Message-ID: <40762.rc189430406@nixpkgs.nixlore.dev>
In-Reply-To: <40762.rc189429736@nixpkgs.nixlore.dev>
References: <40762@nixpkgs.nixlore.dev> <40762.rc189429736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40762#discussion_r189430406
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06ihcb8839zzgk5jcv18kc6nqld4hhj3nk4f3drzcr8n8893v1y8";
> +  };
> +
> +  # test_unicode_properties fails for Python 3

Here you are:
```
======================================================================
ERROR: test_unicode_properties (test_features.FeaturesTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/geojson-2.3.0/tests/test_features.py", line 41, in test_unicode_properties
    obj = geojson.load(file_)
  File "/build/geojson-2.3.0/geojson/codec.py", line 43, in load
    **kwargs)
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/json/__init__.py", line 296, in load
    return loads(fp.read(),
  File "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/lib/python3.6/encodings/ascii.py", line 26, in decode
    return codecs.ascii_decode(input, self.errors)[0]
UnicodeDecodeError: 'ascii' codec can't decode byte 0xc3 in position 28: ordinal not in range(128)

----------------------------------------------------------------------
```
