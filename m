From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove "argsOverride" from linux kernel
Date: Sun, 18 Feb 2018 14:38:09 +0000
Message-ID: <32014.c366520587@nixpkgs.nixlore.dev>
In-Reply-To: <32014@nixpkgs.nixlore.dev>
References: <32014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32014#issuecomment-366520587
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it already the case? 
`  buildLinux = makeOverridable (callPackage ../os-specific/linux/kernel/generic.nix {});`
argsOverride doesn't seem to be used anywhere in nixpkgs. I believe you could even remove the 
`args // rec {`. Seems in line with the recent kernel building improvements.

EDIT: Note the usecase for introducing argsOverride should be  adressed too by https://github.com/NixOS/nixpkgs/pull/31610
