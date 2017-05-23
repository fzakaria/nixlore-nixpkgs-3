From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH and NIX_PYTHON_SCRIPT_NAME
Date: Tue, 23 May 2017 13:24:47 +0000
Message-ID: <25985.c303396476@nixpkgs.nixlore.dev>
In-Reply-To: <25985@nixpkgs.nixlore.dev>
References: <25985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25985#issuecomment-303396476
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay indeed! This is neat. 

The question is now how we look after these two env variables regarding leaking. 
- if the script calls itself, then it will now refer to the correct script and would therefore no longer need these env vars. We could therefore clean them.
- if the script calls another script that is in `libexec`, then it would likely want `NIX_PYTHONPATH` but not `NIX_PROGRAM_NAME` because its value is incorrect. An example is `hplip`. However, if they call themselves, they would have to be wrapped as well. This remains tricky when the code is both a script and an importable module.
- if the script calls another script from another derivation, then we shouldn't leak any of the env vars. An example is a Python 3 tool like Nuitka calling the Python 2-only SCons.
