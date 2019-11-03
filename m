From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-geiger: init at 0.7.3
Date: Sun, 03 Nov 2019 00:48:24 +0000
Message-ID: <72633.rc341831123@nixpkgs.nixlore.dev>
In-Reply-To: <72633.rc341829855@nixpkgs.nixlore.dev>
References: <72633@nixpkgs.nixlore.dev> <72633.rc341829855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72633#discussion_r341831123
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-geiger/default.nix b/pkgs/development/tools/rust/cargo-geiger/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anderejd";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "1lm8dx19svdpg99zbpfcm1272n18y63sq756hf6k99zi51av17xc";
> +  };
> +
> +  doCheck = false;

Network access.
```
---- test_package::case_3 stdout ----
-------------- TEST START --------------
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Differences ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: cargo-geiger/tests/snapshots/mod__test3_package_with_nested_deps.stderr.snap
Snapshot: test3_package_with_nested_deps.stderr
Source: cargo-geiger/tests/mod.rs:44
Old: n.a.
New: Sun,  3 Nov 2019 00:26:17 +0000

+new results
────────────────────────────────────────────────────────────────────────────────
stderr
────────────┬───────────────────────────────────────────────────────────────────
          1 │+error: failed to load source for a dependency on `itertools`
          2 │+
          3 │+Caused by:
          4 │+  Unable to update https://github.com/rust-itertools/itertools.git?rev=8761fbefb3b209
          5 │+
          6 │+Caused by:
          7 │+  failed to clone into: /build/git/db/itertools-eb89fd56766bcf43
          8 │+
          9 │+Caused by:
         10 │+  failed to resolve address for github.com: Name or service not known; class=Net (12)
         11 │+
────────────┴───────────────────────────────────────────────────────────────────
```

Oddly enough, tests seemed to fail even outside of `nix-build` for the release I selected here, but passed on master.

Regardless, it looks like they won't work without network connectivity.
