From: "evelineraine" <evelineraine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Wed, 27 May 2020 20:07:28 +0000
Message-ID: <10597.c634911926@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-634911926
X-GitHub-Login: evelineraine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have worked around this by adding per-profile, version-specific `site-packages` paths to `sys.path` in my local `usercustomize.py`, which I placed in a `$PYTHONPATH` directory.

I use Nix on Fedora. I am now able to import nix-installed `pygit2` in nix-installed `python3.8`.

usercustomize.py: 
```python
nix_profiles = map(Path, os.environ.get("NIX_PROFILES", "").split())

python_version_majorminor = "{}.{}".format(
    sys.version_info.major, sys.version_info.minor
)
site_packages_path = "lib/python{}/site-packages".format(python_version_majorminor)

profile_site_packages = filter(Path.exists,
    map(lambda p: p / site_packages_path, nix_profiles)
)
sys.path.extend(map(str, profile_site_packages))
```

See [usercustomize.py](https://git.sr.ht/~evelineraine/dotfiles/tree/master/.config/python/usercustomize.py#L43) in my dotfiles for a full implementation.
