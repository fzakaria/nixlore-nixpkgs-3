From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet Newtonsoft.Json failes to build on Hydra
Date: Wed, 10 Jun 2015 04:51:38 +0000
Message-ID: <8260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8260
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/build/22994539/nixlog/1

Error:

```
/tmp/nix-build-Newtonsoft.Json-6.0.8.drv-0/Newtonsoft.Json-6.0.8/Src/Newtonsoft.Json/Newtonsoft.Json.csproj (default targets) ->
error : Error building target GetReferenceAssemblyPaths: Access to the path "/nix/store" is denied.
```

Builds fine locally.  How to reproduce?

strace shows xbuild accessing /a, then /a/b, then /a/b/c, etc. when trying to get to /a/b/c/d. 
But that happens for other dotnet libraries, not just for Newtonsoft.Json, so not clear why Newtonsoft.Json fails while the others build fine.

cc @lethalman 

(Not on IRC this week so creating this issue to have the conversation)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8260
