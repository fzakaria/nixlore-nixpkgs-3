From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions with (python?) buildEnv
Date: Wed, 25 Nov 2015 23:26:10 +0000
Message-ID: <11261.c159754250@nixpkgs.nixlore.dev>
In-Reply-To: <11261@nixpkgs.nixlore.dev>
References: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159754250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon 
you can have Python 2.7 kernel when you also use 2.7 Notebook

```
nix-shell -p python27Packages.notebook --run "jupyter notebook"
```

or Python 3.4 kernel when using 3.4 Notebook.

```
nix-shell -p python34Packages.notebook --run "jupyter notebook"
```

Having multiple kernel versions within one Jupyter instance is supported by Jupyter but not here on Nix.
