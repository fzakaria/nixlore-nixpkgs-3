From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Fri, 10 Feb 2017 00:17:35 +0000
Message-ID: <22600.c278819484@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-278819484
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup patchelf is currently totally messed up on go binaries.  The best workaround is probably what you did which is wrapping the keybase binaries with a script that execs the binary with the nix loader.  As you pointed out this can be circumvented when a binary tries to exec itself.  I am currently investigating fixing patchelf so it works with ELF's produced by go since I am running into this issue quite often.
