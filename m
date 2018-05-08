From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4 derivations cannot be built in a sandbox
Date: Tue, 08 May 2018 05:45:59 +0000
Message-ID: <39766.c387291530@nixpkgs.nixlore.dev>
In-Reply-To: <39766@nixpkgs.nixlore.dev>
References: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387291530
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, got it working with the commit above, one of multiple in https://github.com/NixOS/nixpkgs/pull/39514.

When "building" the datasets, a lot of `Makefile not found`, `configure file not found` is printed. Should another phase  be used when it's just about moving files?

Aside from that, the sourced  `@out@/bin/geant4.sh` in `geant4` exports its own dataset environment variables; these are all wrong now, but since `cd` is used to resolve the path the exports fail and the export from `geant4.<version>.data` remain (which is what we want).  Nevertheless, useless errors are printed. Should we omit these exports from `geant4.sh`?
