From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] default to including "man" in outputsToInstall
Date: Thu, 31 Jan 2019 20:15:34 +0000
Message-ID: <35884.c459489703@nixpkgs.nixlore.dev>
In-Reply-To: <35884@nixpkgs.nixlore.dev>
References: <35884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35884#issuecomment-459489703
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg I'm pretty sure `programs.man.enable` is not affected by this.

If I'm not mistaken the outputs of system packages are determined by `environment.extraOutputsToInstall`, not individual package metadata. So if that's correct this only affects `nix-env -i`.

EDIT: Looks like buildEnv does look at both, but `/share/man` paths are not included by default so it should still be ignored.
