From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Sat, 01 Feb 2020 18:37:13 +0000
Message-ID: <78897.rc373794955@nixpkgs.nixlore.dev>
In-Reply-To: <78897.rc373271630@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev> <78897.rc373271630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#discussion_r373794955
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bodono";
> +    repo = "scs-python";
> +    rev = "f02abdc0e2e0a5851464e30f6766ccdbb19d73f0"; # need to choose commit manually, untagged
> +    sha256 = "01ghvyylxql7jvdcwy65wf7y5qykqyqkbysy402zfhgmm9dxizgv";
> +    fetchSubmodules = true;

When I do all of the above, I find:

```
src/scsmodule.c: In function ‘csolve’:
src/scsmodule.c:331:20: error: ‘ScsSettings’ {aka ‘struct SCS_SETTINGS’} has no member named ‘write_data_filename’
  331 |           &(d->stgs->write_data_filename),
      |                    ^~
```
which suggests that our version of `scs` is not in sync with what `python-scs` expects?
