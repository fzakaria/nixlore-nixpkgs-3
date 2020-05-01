From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [feat] composable buildGoModules deps
Date: Fri, 01 May 2020 12:25:50 +0000
Message-ID: <86465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86465
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if buildGoModules took a deps attribute?

I thought a bit about that:

> 
> ```nix
> # use `go vendor` like in this PR
> buildGoModule rec {
>   src = fetchFromGitHub { };
>   deps = fetchGoVendor {
>     inherit src;
>     sha256 = "...";
>   };
> }
> ```

This makes the usage significantly more complex to what we currently have.
It adds a new import and a new function. The advantage is though is that it more obvious to the user what is happening under the hood.

> 
> or:
> 
> ```nix
> # generate a vendor from pre-calculated deps using a tool like vgo2nix
> buildGoModule {
>   src = fetchFromGitHub {};
>   deps = fetchGoDeps ./deps.nix;
> }
> ```

While `fetchGoVendor` is returning a derivation containing the vendor directory, `fetchGoDeps` would ideally an attribute set (go import paths -> derivation) which will be linked into the vendor directory at runtime. The reason for the latter is to save one derivations or one download. I suppose the interface could check the type of `deps` and act accordingly.

> 
> or:
> 
> ```nix
> # use the __noChroot version
> buildGoModule rec {
>   src = fetchFromGitHub { };
>   deps = fetchGoVendorImpure {
>     inherit src;
>   };
> }
> ```
> 
> or:
> 
> ```nix
> # the vendor/ folder is shipped with the source, nothing to do
> buildGoModule rec {
>   src = fetchFromGitHub { };
> }
> ```
> 
> The usage would be slightly more complicated but it would allow to compose the vendor code fetching method.

The questions is, should we not set `deps = fetchGoVendor { inherit vendorSha256; };` internally and make `fetchGoVendor` the default fetcher for `buildGoModule`? This would still allow composability but makes the interface simple for the common case.

_Originally posted by @Mic92 in https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-622254718_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86465
