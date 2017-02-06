From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Mon, 06 Feb 2017 03:36:03 +0000
Message-ID: <14349.c277579637@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-277579637
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason can't just prepend to `PATH` inside the python file when we modify them in `patchPythonScript`, like we currently do to touch up the PYTHONPATH? (see [here](https://github.com/NixOS/nixpkgs/blob/b080748d42d18a3a51e4afacc962d9528ae4200d/pkgs/development/interpreters/python/wrap.sh#L35) and [here](https://github.com/NixOS/nixpkgs/blob/d68aba4cfb5d7998fbd087f7bf6f5d6f9fb5416a/pkgs/development/interpreters/python/wrap-python.nix)). If there isn't a good rationale for it, we could avoid `wrapProgram` (that is, avoid the shell script indirection) and just lean on the `sed` stuff to touch up the environment within the python script itself.
