From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs python repl isn't very terminal-friendly
Date: Tue, 09 Aug 2016 06:37:37 +0000
Message-ID: <17607.c238466411@nixpkgs.nixlore.dev>
In-Reply-To: <17607@nixpkgs.nixlore.dev>
References: <17607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17607#issuecomment-238466411
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default `python` is a stripped version. All packages that use `buildPythonPackage` also depend on this version. 

> It's also kind of awkward to have the distinction, because if I do nix-shell -p pythonPackages.boto3 pythonFull I end up with no readline, but nix-shell -p pythonFull pythonPackages.boto3 gives me a version with readline.

I guess the `setupHook` together with `PYTHONPATH` being evaluated from left to right is responsible for that.

> I do want the overall default experience to be good for people coming from other systems

Do we want `python` to refer to a full version of Python by default, or do we want to point it to something that is sufficient for most users and especially sufficient for most other packages that depend on Python, and taking into account the closure size?
