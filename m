From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Thu, 12 Nov 2026 18:22:48 +0000
Message-ID: <581268.rc4554556969@nixpkgs.nixlore.dev>
In-Reply-To: <581268.rc4534553945@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev> <581268.rc4534553945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#discussion_r4554556969
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112182248.8zNWJ73Hn2TffNctphcqRW-GPMeXom7ay6pT_P7WKu0@z>

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    # tests locate their testdata relative to the source tree
> +    export GOFLAGS=''${GOFLAGS//-trimpath/}
> +
> +    go test ./... -vet=off -p "$NIX_BUILD_CORES" -skip '${skipTestsRegex}'
> +
> +    runHook postCheck
> +  '';

Good call, that works and is cleaner than what I had. `preCheck` exports the `GOFLAGS` and `checkFlags = [ "-skip=${skipTestsRegex}" ]` carries the skip list. The `-vet=off` and `-p "$NIX_BUILD_CORES"` I was passing by hand are already added by `buildGoDir`, so they are gone too.

One thing worth naming, because it is easy to lose silently: `getGoDirs` derives the test scope from `subPackages`:

```bash
concatTo subPackagesArray subPackages
if [[ ${#subPackagesArray[@]} -gt 0 ]]; then
  echo "${subPackagesArray[*]/#/./}"
```

So with `subPackages = [ "cmd/bindery" ]`, dropping the `checkPhase` override tests only `./cmd/bindery` and every `internal/*` test quietly stops running. `auth0-cli` handles this with `unset subPackages` in `preCheck`, which I copied. Verified it works under `__structuredAttrs`: the check phase now reports 70 packages, which is exactly the number of directories in the source tree containing a `*_test.go` file. The only non-`ok` line is `tests/canary`, which is behind build tags and reports `build constraints exclude all Go files`; `buildGoDir` tolerates that.
