From: "guillaumekoenig" <guillaumekoenig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reno: init at 1.8.0
Date: Sat, 29 Oct 2016 11:34:10 +0000
Message-ID: <19866.rc85638884@nixpkgs.nixlore.dev>
In-Reply-To: <19866.rc85277451@nixpkgs.nixlore.dev>
References: <19866@nixpkgs.nixlore.dev> <19866.rc85277451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19866#discussion_r85638884
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22182,6 +22182,29 @@ in modules // {
> [...]
> +      url = "mirror://pypi/r/reno/${name}.tar.gz";
> +      sha256 = "1pqg0xzcilmyrrnpa87m11xwlvfc94a98s28z9cgddkhw27lg3ps";
> +    };
> +
> +    # Tests require gnupg1 and git
> +    doCheck = false;
> +
> +    dontStrip = true;

Leaving dontStrip at false produces the following output :

```
stripping (with flags -S) in /nix/store/xs5h6gyp4fk1vl5ksx67kw9lasff1wyx-reno-1.8.0/lib  /nix/store/xs5h6gyp4fk1vl5ksx67kw9lasff1wyx-reno-1.8.0/bin 
strip:/nix/store/xs5h6gyp4fk1vl5ksx67kw9lasff1wyx-reno-1.8.0/lib/python2.7/site-packages/reno/sphinxext.pyc: File format not recognized
strip:/nix/store/xs5h6gyp4fk1vl5ksx67kw9lasff1wyx-reno-1.8.0/lib/python2.7/site-packages/reno/__init__.py: File format not recognized
strip:/nix/store/xs5h6gyp4fk1vl5ksx67kw9lasff1wyx-reno-1.8.0/lib/python2.7/site-packages/reno/__init__.pyc: File format not recognized
...
```

My understanding was that strip is only meaningful on elf binaries.
