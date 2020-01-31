From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Fri, 31 Jan 2020 13:22:43 +0000
Message-ID: <78897.c580731068@nixpkgs.nixlore.dev>
In-Reply-To: <78897@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#issuecomment-580731068
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had originally done that but wasn't sure what the best/most replicable
way of moving the C source to source/scs was. I will look at the quoted
example.

On Thu, Jan 30, 2020, 7:56 PM Benjamin Hipple <notifications@github.com>
wrote:

> *@bhipple* requested changes on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/scs/default.nix
> <https://github.com/NixOS/nixpkgs/pull/78897#discussion_r373271630>:
>
> > +  # check inputs
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "scs";
> +  version = "2.1.1";
> +
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bodono";
> +    repo = "scs-python";
> +    rev = "f02abdc0e2e0a5851464e30f6766ccdbb19d73f0"; # need to choose commit manually, untagged
> +    sha256 = "01ghvyylxql7jvdcwy65wf7y5qykqyqkbysy402zfhgmm9dxizgv";
> +    fetchSubmodules = true;
>
> Ihttps://github.com/bodono/scs-python/blob/master/setup.py
> If you look at what the upstream src repo and setup.py are doing, it
> appears they're shipping the scs C library as a git submodule, then
> having python recompile it from scratch.
>
> In the nix distro, we generally prefer to have the C package stand-alone,
> then have the python package just link the package as a proper distribution
> dependency without vendoring. An example of a package that does this is
> pyarrow:
>
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyarrow/default.nix
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/78897?email_source=notifications&email_token=ACNZYI3UY24VSDUTC4WZ2A3RANZKLA5CNFSM4KN26G32YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCTXX7SY#pullrequestreview-351240139>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYI5HCGHDBXIUM4UDW6DRANZKLANCNFSM4KN26G3Q>
> .
>
