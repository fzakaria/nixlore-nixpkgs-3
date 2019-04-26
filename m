From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: propagatedUserEnv could be extended to better specify how to integrate the package into the environment
Date: Fri, 26 Apr 2019 18:30:27 +0000
Message-ID: <60278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60278
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, `propagatedUserEnv` is used in many desktop-related packages, to ensure that the system or user environment has packages that are needed at runtime. In most cases the application locates such dependencies by searching in profile directories (often assisted by environment variables such as `XDG_DATA_DIRS` and `PATH`).

However, whether the correct files are linked into the environment depends on how the environment is generated, especially on the `pathsToLink` used in `buildEnv`. This is currently not addressed well. For example, `system-path.nix` (which builds `/run/current-system/sw`) hardcodes a bunch of default entries for `pathsToLink`, and the Plasma NixOS module just adds `/share` to `pathsToLink` (which affects the entire system environment, not just Plasma things). One can grep the NixOS modules to see all cases where modules set `environment.pathsToLink` to ensure that some part of some packages is linked in.

`nix-env` and other user environment managers also lack precise information about which paths need to be linked in. It seems to me that `nix-env` uses `pathsToLink=["/"]` but I am not 100% sure. Which ironically sometimes results in an app running fine when installed with `nix-env` but not in the system environment (because some needed paths were not linked).

## Proposal

First, I don't like how `propagatedUserEnv` is implemented through shell scripts and `nix-support/propagated-user-env-packages`. Using `passthru` would be more elegant and would make it simpler to support including more detailed information about environment dependencies. So if we make improvements in this area, it should be a new system that uses `passthru`.

It should be possible for a package to specify, via `passthru`, that it requires **specific paths from specific packages** to be linked in the environment. The `buildEnv` implementation would look at these specifications and ensure that the requested paths are linked. Paths not requested would not be linked if not required, e.g. a package requested in this way could end up with only `/share` linked and not `/bin` even if it has something in `/bin`.

It could look like this in a package definition:
```nix
passthru = {
    environmentDependencies = [
        { package = some_package; pathsToLink = [ "/share" ]; }
        { package = another_package; pathsToLink = [ "/bin" ]; }
    ];
};
```

From the perspective of `buildEnv`, these specifications are not recursive. In particular, `buildEnv` only considers the `environmentDependencies` of packages that are requested to be in the environment at the top level. Automatic propagation of `environmentDependencies` of a library to applications depending on it could be implemented via `mkDerivation` and additional `passthru` attributes (without `buildEnv` having to deal with this).

The general idea of a package specifying how to integrate it into the environment could be extended to other kinds of specifications, like which environment variables need to be set (if perhaps the environment would someday be responsible for generating executable wrappers).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60278
