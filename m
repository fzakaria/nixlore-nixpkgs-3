From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: respect user-chosen output even with extraOutputsToInstall
Date: Mon, 30 May 2016 19:36:40 +0000
Message-ID: <15816.c222545320@nixpkgs.nixlore.dev>
In-Reply-To: <15816@nixpkgs.nixlore.dev>
References: <15816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15816#issuecomment-222545320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this depends on what the option is supposed to mean, as the user explicitly passed `extraOutputsToInstall`, too. I can't see a clear winner ATM.

Note that this is set by nixos config for the system env, and this PR may e.g. exclude some man pages in some configs (when modules put `foo.out` or `foo.bin` into `systemPackages`). It would seem better to me to include them in those cases, but maybe that should be expressed in some other way...
