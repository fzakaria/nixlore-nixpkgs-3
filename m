From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ycmd fails to work with Atom you-complete-me plugin due to wrapper script
Date: Thu, 07 Apr 2016 18:42:38 +0000
Message-ID: <14349.c207044820@nixpkgs.nixlore.dev>
In-Reply-To: <14349@nixpkgs.nixlore.dev>
References: <14349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14349#issuecomment-207044820
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We absolutely should fix this, but I'm not sure how. There's nothing we can do about the wrapper because `PYTHONPATH` absolutely has to be set, and we can't patch you-complete-me either because it's not distributed through nix. cc @domenkozar `buildPythonApplication` also uses a bash wrapper, right?

> And atom-youcompleteme can't execute **main**.py directly without running python command because there is an option for user to choose which python executable to use(useful when multiple versions of python installed).

That's quite ironic, the shell wrapper exists for exactly that purpose, it allows us to use specific versions of dependencies.
