From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk{2,3}-x11 fails to build on Darwin
Date: Fri, 24 May 2019 05:50:36 +0000
Message-ID: <61891.c495481112@nixpkgs.nixlore.dev>
In-Reply-To: <61891@nixpkgs.nixlore.dev>
References: <61891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61891#issuecomment-495481112
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I'm still having issues with this, but it may be due to the merged changes from yesterday not yet being available in `unstable`.

My problem arose from using `vim_configurable` because it depends on gtk{2,3}. However, it is possible to work around this by eliminating the gtk dependency by overriding the `guiSupport` parameter. This was useful for me because I use vim from a terminal. See snippet below:

```nix
# with gtk{2,3} (old way):
pkgs.vim_configurable.customize { /*...*/ }
```
```nix
# without gtk{2,3} (workaround):
let
overridden = pkgs.vim_confirgurable.override { guiSupport = "false"; };
in
overridden.customize { /*...*/ }
```
