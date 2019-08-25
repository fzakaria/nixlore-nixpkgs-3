From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wev: init at 2019-08-11
Date: Sun, 25 Aug 2019 21:14:50 +0000
Message-ID: <67460.rc317415142@nixpkgs.nixlore.dev>
In-Reply-To: <67460.rc317414587@nixpkgs.nixlore.dev>
References: <67460@nixpkgs.nixlore.dev> <67460.rc317414587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67460#discussion_r317415142
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wev/default.nix b/pkgs/tools/misc/wev/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, wayland, wayland-protocols, libxkbcommon
> +}:
> +
> +let
> +  version = "2019-08-11";
> +  commit = "47d17393473be152cf601272faf5704fff1c3f92";
> +in stdenv.mkDerivation {
> +  pname = "wev-unstable";

Does this have any advantage?

IMO this variant makes more sense as the version in NixOS always begins with a digit and it would also be consistent with `parseDrvName`:
```
nix-repl> builtins.parseDrvName "wev-unstable-2019-08-11"
{ name = "wev-unstable"; version = "2019-08-11"; }
```

From the Nixpkgs manual:
> - The version part of the name attribute must start with a digit (following a dash) — e.g., "hello-0.3.1rc2".
> - If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

but it would still "violate" the following (assuming it actually refers to the `pname` part):
> - The name attribute should be identical to the upstream package name.

Though I see that having `-unstable` in `pname` looks a bit strange/wrong.
