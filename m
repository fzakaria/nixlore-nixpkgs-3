From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse with Marketplace does not work (glib gschemas error)
Date: Mon, 22 Aug 2016 22:32:33 +0000
Message-ID: <16521.c241571774@nixpkgs.nixlore.dev>
In-Reply-To: <16521@nixpkgs.nixlore.dev>
References: <16521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16521#issuecomment-241571774
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error with eclipse-sdk-46. Eclipse crashes as soon as it opens an auto-complete popup, and displays the above error message.

I have installed plugins, but no idea if it is related.

It looks like eclipse searches for gschemas.compiled but does not find it.
```
$ strace -ff -e trace=file $(nix-build "<nixpkgs>" -A eclipses.eclipse-sdk-46)/bin/eclipse |& grep -i schemas 
[pid 20157] open("/run/current-system/sw/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 20157] open("/nix/var/nix/profiles/default/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
[pid 20157] open("/home/layus/.nix-profile/share/glib-2.0/schemas/gschemas.compiled", O_RDONLY) = -1 ENOENT (No such file or directory)
```
/cc @rycee, as you made significant changes to eclipse and may know more than we do.
/cc @lethalman, @domenkozar, @vcunat, maybe related to #1455 and gschemas insanity
