From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Wed, 12 Oct 2016 12:39:49 +0000
Message-ID: <19309.c253201973@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-253201973
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, we can simply add an alias. However, `tkinter` won't work exactly the same as Python packages. E.g., all Python packages have `python` as `propagatedBuildInput`, but `tkinter` doesn't. A simple fix would be to use `mkPythonDerivation` and then copy the contents of `python.tkinter`. But then `python.tkinter` and `pythonPackages.tkinter` would be slightly different.
