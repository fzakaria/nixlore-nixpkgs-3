From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad virtualenv patch breaking pipenv on Python 3.7.2
Date: Tue, 12 Mar 2019 14:02:09 +0000
Message-ID: <57008.c472013370@nixpkgs.nixlore.dev>
In-Reply-To: <57008@nixpkgs.nixlore.dev>
References: <57008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57008#issuecomment-472013370
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround for patching configuration.nix (this is probably more verbose than it should be)
```
nixpkgs.config.packageOverrides = pkgs : rec {
      python37Packages = pkgs.python37Packages.override (oldAttrs: {
        overrides = self: super: {
          virtualenv = super.virtualenv.overrideAttrs ( z : rec {
            postPatch = ''
              substituteInPlace virtualenv.py --replace "py_version" "PY_VERSION"
            '';
          });
        };
      });
```
~This uncovers more error after creating the virtualenv symlinks:~ Nvm, it works. I had to do more cleanup in addition to `find $VENVPATH -type l delete` before refreshing the venv.
```
Fatal Python error: initfsencoding: Unable to get the locale encoding
LookupError: no codec search functions registered: can't find encoding
```
