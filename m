From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `private` option to `fetchFromGitLab`
Date: Thu, 11 Jul 2019 21:45:13 +0000
Message-ID: <43583.c510665973@nixpkgs.nixlore.dev>
In-Reply-To: <43583@nixpkgs.nixlore.dev>
References: <43583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43583#issuecomment-510665973
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus I just have the key in the default location `~/.ssh/id_rsa`, with default permissions. I do not use ssh-agent. I believe the error is happening before phases. 

```
{ lib, buildPythonPackage, fetchgitPrivate, setuptools, fetchgit
}:

buildPythonPackage rec {
  pname = "XXXX";
  version = "XXXX";
  src = fetchgit {
    url = "git@github.com:XXXX/${pname}.git";
    rev  = "XXXX";
    sha256 = "XXXX";
  };

  propagatedBuildInputs = [
    setuptools
  ];

  meta = with lib; {
    homepage = "https://github.com/XXXX";
    maintainers = with maintainers; [ tbenst ];
  };
}
```

Output:
```
these derivations will be built:
  /nix/store/v7gxjk4a59a7j0z25qz0000000000000-XXXX-2717bd5.drv
  /nix/store/ywfqcqm30yvz4lahyn10000000000000-python3.7-XXXX-2717bd5493816b1d1925a49b6d10000000000000.drv
  /nix/store/kqr37ffj16vr9qap6l00000000000000-shell.drv
building '/nix/store/v7gxjk4a59a7j0z25qz0000000000000-XXXX-2717bd5.drv'...
exporting git@github.com:XXX/XXXX.git (rev 2717bd5493816b1d1925a49b6d10000000000000) into /nix/store/fp3b65j2rzn3vvcv0k0000000000000-XXXX-2717bd5
Initialized empty Git repository in /nix/store/fp3b65j2rzn3vvcv0k0000000000000-XXXX-2717bd5/.git/
Could not create directory '/var/empty/.ssh'.
Host key verification failed.
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
Could not create directory '/var/empty/.ssh'.
Host key verification failed.
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
Unable to checkout 2717bd5493816b1d1925a49b6d10000000000000 from git@github.com:XXX/XXXX.git.
```
I've also tried `fetchgitPrivate`:
```
Can't open user config file /var/lib/empty/config: No such file or directory
fatal: Could not read from remote repository.
```

And `fetchFromGitHub`
```
Error: Private fetchFromGitHub requires the nix building process (nix-daemon in multi user mode) to have the NIX_GITHUB_PRIVATE_USERNAME and NIX_GITHUB_PRIVATE_PASSWORD env vars set.
```

This last one seems promising, but I'm not sure how to set the env vars for the nix building process, and I'm not sure what user this is!
(Edited)
