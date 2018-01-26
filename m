From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove cruft from platform descriptions
Date: Fri, 26 Jan 2018 06:53:18 +0000
Message-ID: <34274.c360698865@nixpkgs.nixlore.dev>
In-Reply-To: <34274@nixpkgs.nixlore.dev>
References: <34274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34274#issuecomment-360698865
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a PR in the works (should be ready tomorrow) that allows to do
```
my_kernel = buildLinux {
kernelAutoModules=true, ignoreConfigErrors=true, kernelPreferBuiltin
}
``` 
which makes for a much better experience as it looks more like your typical derivation.
 I let the parameters kernelAutoModules etc as defaults in the platform sets. Do you suggest I remove these parameters from these platform sets https://github.com/NixOS/nixpkgs/blob/master/lib/systems/platforms.nix#L36 ?
