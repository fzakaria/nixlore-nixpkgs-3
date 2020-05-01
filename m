From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 01 May 2020 05:25:25 +0000
Message-ID: <86376.c622254718@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-622254718
X-GitHub-Login: Mic92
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
