From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GIMP: does not reuse already running GIMP instance
Date: Tue, 03 Apr 2018 02:54:39 +0000
Message-ID: <36341.c378112332@nixpkgs.nixlore.dev>
In-Reply-To: <36341@nixpkgs.nixlore.dev>
References: <36341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36341#issuecomment-378112332
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a regression in the nixpkg for GIMP (that is, did it open separate instances before) or is this just expected behavior for GIMP?

Looking at GIMP on my system I suspect this is because it's launched with a wrapper.

```
$ cat $(which gimp)
#! /nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash -e
...
...
...
exec -a "$0" "/nix/store/2ldffql8sbq1ifbwdcp5nd6bmsm7pjrc-gimp-2.8.22/bin/.gimp-wrapped"  "${extraFlagsArray[@]}" "$@"
```

I'm not 100% on this, but I'm pretty sure with the way this is being `exec`ed this would always start a new process.
