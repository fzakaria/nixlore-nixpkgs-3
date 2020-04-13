From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypandoc: unstable-2018-06-18 -> 1.5
Date: Mon, 13 Apr 2020 11:33:36 +0000
Message-ID: <85131.rc407437936@nixpkgs.nixlore.dev>
In-Reply-To: <85131.patch.9d03736a4cee@nixpkgs.nixlore.dev>
References: <85131@nixpkgs.nixlore.dev> <85131.patch.9d03736a4cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85131#discussion_r407437936
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
> @@ -3,21 +3,21 @@
> [...]
>  
>    postPatch = ''
>      # set pandoc path statically
>      sed -i '/^__pandoc_path = None$/c__pandoc_path = "${pandoc}/bin/pandoc"' pypandoc/__init__.py
>  
>      # Fix tests: requires network access
> -    substituteInPlace tests.py --replace "pypandoc.convert(url, 'html')" "'GPL2 license'"
> +    substituteInPlace tests.py --replace "pypandoc.convert_file(url, 'html')" "'GPL2 license'"

This changes [the test case](https://github.com/bebraw/pypandoc/blob/1.5/tests.py#L182-L185)
```python
    def test_basic_conversion_from_http_url(self):
        url = 'https://raw.githubusercontent.com/bebraw/pypandoc/master/README.md'
        received = pypandoc.convert_file(url, 'html')
        assert "GPL2 license" in received
```
to
```python
    def test_basic_conversion_from_http_url(self):
        url = 'https://raw.githubusercontent.com/bebraw/pypandoc/master/README.md'
        received = 'GPL2 license'
        assert "GPL2 license" in received
```
... thereby defeating the purpose of that test case. Wouldn't it be more prudent to skip or completely remove that test case?

(Off course, the current revision of the derivation already does an analogous replacement, so this probably shouldn't block this PR.)
