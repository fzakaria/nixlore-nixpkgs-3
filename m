From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Thu, 28 May 2015 02:11:14 +0000
Message-ID: <7955.c106146113@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-106146113
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lethalman,

I grepped around for setup-hooks I found these:
envHooks, crossEnvHooks, unpackCmdHooks, postHooks, preFixupHooks, fixupOutputHooks
Not sure when exactly they are invoked (what's postHooks running after?).

Also looks like this lives mostly in shell-scripting space as opposed to Nix space so might loose some flexibility.  For instance, I'd like to pass an exes attribute that's itself a set like I did for nUnitRunners:

``` nix
  nUnitRunners = fetchNuGet {
    name = "NUnit.Runners";
    version = "2.6.4";
    sha256 = "11nmi7vikn9idz8qcad9z7f73arsh5rw18fc1sri9ywz77mpm1s4";
    dlls = [ "tools/lib/*.dll" ];
    exes = { 
      "nunit-agent" = "tools/nunit-agent.exe";
      "nunit-console" = "tools/nunit-console.exe";
      "nunit-editor" = "tools/nunit-editor.exe";
      "nunit" = "tools/nunit.exe";
      "pnunit-agent" = "tools/pnunit-agent.exe";
      "pnunit-launcher" = "tools/pnunit-launcher.exe";
    };  
  };  
```

Don't see an easy way to iterate over the key/value pairs.

Are you sure these setup-hooks are the way to go and that it's not better to create an mkDotnetDerivation function?
