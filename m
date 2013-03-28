From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Thu, 28 Mar 2013 16:35:43 +0000
Message-ID: <386.c15598984@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15598984
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, here's the problem while building stdenv's early bootstrap (stdenvLinuxBoot1Pkgs.perl):

```
Directories to use for library searches?
[/scratch/cmhoward/nixstore/4scwgx5dzq1801704xvrpp3libnwax7h-bootstrap-glibc/lib /lib/../lib64 /usr/lib/../lib64 /lib /usr/lib]  
```

I only have

```
Directories to use for library searches?
[/nix/store/jicdcdxvwpn34z7ksp5rapfdhh1x0zvm-bootstrap-glibc/lib]
```

Then the system libraries are detected, but these directories are _correctly_ not searched when linking, so that's what makes the build fail. I'll try to modify the no-sys-dirs patch to fix this.
