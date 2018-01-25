From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] kernel doc: explain how to configure custom kernel
Date: Thu, 25 Jan 2018 04:00:06 +0000
Message-ID: <29944.c360354325@nixpkgs.nixlore.dev>
In-Reply-To: <29944@nixpkgs.nixlore.dev>
References: <29944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29944#issuecomment-360354325
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prepare a patch that makes kernel overrides easier (i.e., moves fields out of platform), yet I lose my way when it comes to override `hostPlatform` from an overlay
```
  test-platform =  {
    name="zizou";
    kernelAutoModules = false;
    kernelExtraConfig = mptcpKernelExtraConfig ;
    ignoreConfigErrors = true;
    kernelPreferBuiltin = true;
  };

  # builtins.currentSystem returns "x86_64-linux"
  test-localSystem = let system = super.lib.systems.elaborate { system = builtins.currentSystem; };
   in super.lib.recursiveUpdate (system) { platform = system.platform // test-platform; };

  my_kernel = linux_mptcp.override ({
      modDirVersion="4.9.60-00010-g5a1ca10181c6";
      name="mptcp-local";
     # it doesn't seem used
      hostPlatform=test-localSystem;
```
In nix-repl: 
`my_kernel.configfile.platformName ` still prints "pc" while I expect "zizou".
I am trying to investigate what I do wrong but feel free to bump in if you have a solution :)
