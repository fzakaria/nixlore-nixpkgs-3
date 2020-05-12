From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting readline in lldb site-packages
Date: Tue, 12 May 2020 11:02:17 +0000
Message-ID: <87657.c627271162@nixpkgs.nixlore.dev>
In-Reply-To: <87657@nixpkgs.nixlore.dev>
References: <87657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87657#issuecomment-627271162
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't check for a full repro on unstable because even tough we still have the python27 packages , lldb now only has a python3.7 site-packages, but it seems to work with;
```
nix-shell -I nixpkgs=channel:nixos-unstable -p "python37.withPackages (p: [ p.pudb ])" lldb --run 'PYTHONPATH="$PYTHONPATH":$(nix-build -I nixpkgs=channel:nixos-unstable --no-link "<nixpkgs>" -A lldb)/lib/python3.7/site-packages python -c "import lldb; import pudb; pu.db"'
```
I don't know where the bindings come from.
Also the directory still has the readline.so, so maybe it's not a conflict, I don't know.
