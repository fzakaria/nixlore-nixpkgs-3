From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: exclude all makeScope attributes from splicedPackagesWithXorg
Date: Fri, 13 Sep 2019 14:37:47 +0000
Message-ID: <68525.c531262644@nixpkgs.nixlore.dev>
In-Reply-To: <68525@nixpkgs.nixlore.dev>
References: <68525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68525#issuecomment-531262644
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we do

```nix
 makeScope = newScope: f:
   let rawSet = f self; 
       self = rawSet // { 
         newScope = scope: newScope (self // scope); 
         callPackage = self.newScope {}; 
         overrideScope = g: lib.warn 
           "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern." 
           (makeScope newScope (lib.fixedPoints.extends (lib.flip g) f)); 
         overrideScope' = g: makeScope newScope (lib.fixedPoints.extends g f); 
         packages = f;
         include rawSet;
       }; 
   in self; 
```
and then do
```nix
splicedPackagesWithXorg = splicedPackages // splicedPackages.xorg.rawSet;
````

Yes, `fix f = f (fix f)`, but I am concerned that if the fixed point doesn't exist, then `packages self` will lead to more confusing errors than `rawSet`.
