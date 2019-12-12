From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-shrunk: preserve module priorities from build
Date: Thu, 12 Dec 2019 20:39:11 +0000
Message-ID: <75181.c565177041@nixpkgs.nixlore.dev>
In-Reply-To: <75181@nixpkgs.nixlore.dev>
References: <75181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75181#issuecomment-565177041
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir The main motivation was actually to get rid of these warnings. For the functional difference, well let me quote from https://lwn.net/Articles/260856/, because I couldn't phrase it better:

> When multiple built-in [kernel] modules (especially drivers) provide 
the same capability, they're prioritized by link order specified by the 
order listed in Makefile.  This implicit ordering is lost for loadable
modules.

> When driver modules are loaded by udev, what comes first in
modules.alias file is selected.  However, the order in this file is
indeterministic (depends on filesystem listing order of installed
modules).  This causes confusion.

> modules.order [...] contains the name of modules ordered 
according to Makefile [of the Kernel]. [...] depmod [...] 
generates output files according to this file.

For this to work the file must be available to depmod and temporarily copying it over is the simplest and most reliable solution for that. Note that the file is removed after depmod has been run, so it should not impact the size of the output beyond adjusting module preferences to what has actually been chosen for the kernel.

Granted, the proper Nix way would be to adjust the search path used by depmod to the nix store path where modules.order and its sibling live, but I expect endless pain and horror from going that route.
Similar arguments apply for modules.builtin.
