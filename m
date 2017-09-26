From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Selecting python interpreter in PyCharm is slow
Date: Tue, 26 Sep 2017 16:13:19 +0000
Message-ID: <29803.c332251254@nixpkgs.nixlore.dev>
In-Reply-To: <29803@nixpkgs.nixlore.dev>
References: <29803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29803#issuecomment-332251254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's see whether I understand what your issue is.

When you create a project with PyCharm and you want to select an interpreter, you browse to one, e.g. through the Nix store for which loading all entries may take a long time. Is this the issue you're facing? If so, how is that a Nixpkgs issue? You may consider creating an `out-link` to your Python environment, e.g. `nix-build -A python -o ~/myEnvs/mypython`. I suggest doing that in any case.
