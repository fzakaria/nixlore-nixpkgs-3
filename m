From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Thu, 09 Jan 2020 22:12:58 +0000
Message-ID: <75561.c572780645@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-572780645
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following work: `../sopc_builder/bin/qsys-generate`, `./quartus_map`, `quartus_fit`, `quartus_asm`, `quartus_sta`, `quartus_eda`. Some others give me errors that they are not available with my license, or that I am missing command-line arguments but they do run.

`vsim` still does not work - ~however Ubuntu 18.04 is supported which has `freetype-2.8.1`, so it is not *exactly* the same issue. I get the same error on Ubuntu, the missing file seems to be `/usr/local/bin/InitializeINIFile` on Ubuntu and `/run/current-system/sw/bin/InitializeINIFile` on Nix.~ I read the documentation wrong, ModelSim is only supported on RHEL6-7 and SUSE SLE 11-12 - I don't have any subscription to these so I cannot test it in the supported case. Some sites suggest I am missing `libpng-12`
