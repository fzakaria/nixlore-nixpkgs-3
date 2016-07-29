From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Fri, 29 Jul 2016 08:09:21 +0000
Message-ID: <16199.c236120476@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-236120476
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest you use `python.withPackages` that creates a Python environment with the packages that you need (like `pyqt5`) through `python.buildEnv`, and then add this derivation to the `propagatedBuildInputs` of your package. If you then patch the shebangs, the shebangs of the [Python scripts](https://github.com/linuxdeepin/deepin-emacs/tree/master/site-lisp/extensions/webkit) will point to the interpreter that is in this Python environment.
