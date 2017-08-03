From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsec fix kernel version
Date: Thu, 03 Aug 2017 20:37:46 +0000
Message-ID: <25743.c320083249@nixpkgs.nixlore.dev>
In-Reply-To: <25743@nixpkgs.nixlore.dev>
References: <25743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25743#issuecomment-320083249
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus  I've used the following if you are interested in compiling.

<pre>
{ stdenv, hostPlatform, fetchFromGitHub, perl, buildLinux, ...}@args:
let
  kernelPath = <nixpkgs> + "/pkgs/os-specific/linux/kernel/";
  branch = "4.9";
  version = branch + ".40";
  revision = "74213b1";
in import (kernelPath + "/generic.nix") (args // {
   inherit version;
   ignoreConfigErrors = true;
   extraMeta.branch = branch;
   modDirVersion = version + "-unofficial+grsec";
   src = fetchFromGitHub {
     owner = "minipli";
     repo = "linux-unofficial_grsec";
     rev = revision;
     sha256 = "1rv345hciwc1mjz6r8wx8f0fqd4mkc84q36nna7xq1rlgml8m933";
   };
   kernelPatches = args.kernelPatches;
   features.iwlwifi = true;
   features.efiBootStub = true;
   features.needsCifsUtils = true;
   features.netfilterRPFilter = true;
} // (args.argsOverride or {}))
</pre>
