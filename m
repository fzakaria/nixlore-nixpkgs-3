From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tootstream
Date: Wed, 27 May 2020 14:53:08 +0000
Message-ID: <65187.rc431199522@nixpkgs.nixlore.dev>
In-Reply-To: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev> <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187#discussion_r431199522
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mastodonpy/default.nix b/pkgs/development/python-modules/mastodonpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.4.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1229wbckanp08bbqajsn31ggvay271d883nca28wpvsaqdsv8ci5";
> +  };
> +
> +  propagatedBuildInputs = [ decorator six requests pytz dateutil python_magic ];

I guess setuptools is missing here, because I'm getting this error:
```
[nix-shell:~/.cache/nixpkgs-review/pr-65187]$ tootstream 
Traceback (most recent call last):
  File "/nix/store/k2b74bln8j3hkmbqnaws3wdkv6dw4m3m-tootstream-0.3.7/bin/.tootstream-wrapped", line 6, in <module>
    from tootstream.toot import main
  File "/nix/store/k2b74bln8j3hkmbqnaws3wdkv6dw4m3m-tootstream-0.3.7/lib/python3.7/site-packages/tootstream/toot.py", line 22, in <module>
    import pkg_resources  # part of setuptools
ModuleNotFoundError: No module named 'pkg_resources'
```
