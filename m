From: "ebaday" <ebaday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install a new KDE theme
Date: Mon, 08 Feb 2021 15:15:21 +0000
Message-ID: <76615.c775219587@nixpkgs.nixlore.dev>
In-Reply-To: <76615@nixpkgs.nixlore.dev>
References: <76615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76615#issuecomment-775219587
X-GitHub-Login: ebaday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to understand the cause of the malfunction, but I'm new NiX user, so I don't know how to fix it correctly.

When installing the theme kpackagetool tries to install the dependencies, which are described in the package by links in the form of kns://. To handle such links, the knshandler plugin was created. This plugin is part of the frameworkintegration package.

As far as I understood, the path to search the knshandler is **hard-coded** to the installation location of the kpackage package. As a result, on NixOS the search for knshandler occurs along the following path
`<hash>-kpackage-<version>/libexec/kf5/kpackagehandlers/knshandler.`

But rigth path is:
`<hash>-frameworkintegration-<version>/libexec/kf5/kpackagehandlers/knshandler`

I didn't find solution to change search direction without code changes. For test purposes was created symbolic link from <hash>-kpackage-<version>/libexec to hash>-frameworkintegration-<version>/libexec.
``` bash
akazakov@werf> ls -al /nix/store/jl55h46yf5fgh0lmz7gf3ickg8f98fam-kpackage-5.73.0                                                                                           /nix/store
total 4
dr-xr-xr-x 1 root root        30 Feb  8 17:08 .
drwxrwxr-t 1 root nixbld 1080160 Feb  8 17:25 ..
dr-xr-xr-x 1 root root       114 Jan  1  1970 lib
lrwxrwxrwx 1 root root        79 Feb  8 17:08 libexec -> /nix/store/lnbhlm8a9c8xvqkr8j9l3d64dsh3kwvw-frameworkintegration-5.73.0/libexec
dr-xr-xr-x 1 root root        12 Jan  1  1970 share
```
Everything works without any troubles but it can't be normal solution.

There are no problem on the traditional Linux distributions i think.
