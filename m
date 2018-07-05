From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Thu, 05 Jul 2018 06:12:17 +0000
Message-ID: <42838.c402616438@nixpkgs.nixlore.dev>
In-Reply-To: <42838@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#issuecomment-402616438
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg thanks for reviewing/merging the structured config PR \o/

Being able to specify required config for packages was one of the motivation. I would love some feedback on how to best achieve this since the current way is not practical aka:
```
openvswitch = stdenv.mkDerivation {
....
  passthru.kernelExtraConfig = with import ../../../../lib/kernel.nix { inherit (kernel) version; lib = stdenv.lib; }; {
    OPENVSWITCH  = whenAtLeast "2.0" yes;
  };
}
```
I moved the version dependant filters `whenAtLeast` etc.. out of lib/kernel.nix so that lib/kernel.nix can be imported by lib/default.nix. This replaces `with import ../../../../lib/kernel.nix { inherit (kernel) version; lib = stdenv.lib; };` with `with import lib.kernel;` but I am still stuck with
`  passthru.kernelExtraConfig = { OPENVSWITCH  = yes; }`

The problem is that if we just pass it like this
```
  my_lenovo_kernel = prev.linux_latest.override({
    structuredExtraConfig = prev.pkgs.openvswitch.passthru.kernelExtraConfig;
})
```
it erases conditions (e.g.,  `whenAtLeast` ) in common-config.nix such as 
`OPENVSWITCH  = optional whenAtLeast "3.4" yes;`

 I wonder if it wouldn't be better to have packages define a list of config items like `passthru.kernelExtraConfig  = [ OPENVSWITCH ];`and have the kernel config logic enable these the common-config.nix (strip the optional for instance) ?

To sum up, the best interface would be IMO to have in common-config.nix
`OPENVSWITCH  = optional whenAtLeast "3.4" no;` 
and find some way to turn this into `OPENVSWITCH  = whenAtLeast "3.4" yes;` when building my_lenovo_kernel (cf previous example).
