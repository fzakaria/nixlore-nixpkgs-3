From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow-build: enable on darwin
Date: Thu, 12 Dec 2019 00:55:06 +0000
Message-ID: <74334.c564800612@nixpkgs.nixlore.dev>
In-Reply-To: <74334@nixpkgs.nixlore.dev>
References: <74334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74334#issuecomment-564800612
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra doesn't seem to be able to build it:
https://hydra.nixos.org/job/nixpkgs/trunk/python37Packages.tensorflow.x86_64-darwin

I don't understand why in https://hydra.nixos.org/build/108086001 we got
```
Neither 'python3' nor 'python' were found on the target platform's PATH, which is:
```
when I can do
```
# nix-store -r /nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env
# ls /nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python* 
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python-config
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python3
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python3-config
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python3.7
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python3.7-config
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python3.7m
/nix/store/b2nfnj6m9m3ibbm9gwb54c39xh3x86wf-python3-3.7.5-env/bin/python3.7m-config
```
