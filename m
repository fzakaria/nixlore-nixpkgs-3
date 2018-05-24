From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Thu, 24 May 2018 16:08:46 +0000
Message-ID: <41028.c391771239@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-391771239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have three options (ordered by difficulty of implementation):

1. Leave it as is and maybe add some bit of documentation on which modules can/should be added to `extraComponents`.
2. As described above, ignore modules that are in `extraComponents` but not in `availableComponents`, i.e. that don't occur in `requirements_all.txt`. Maybe print a warning that the module name might be misspelled.
3. Store a list of *all* Home Assistant components, not just those in `requirements_all.txt`, and allow any of these components to be in `extraComponents`. Abort with an error if a member of `extraComponents` is not in the list of all components. If it is done this way, some people might be confused as to which components to add to `extraComponents` (e.g. `matrix` and not `notify.matrix` because only the former has dependencies).
