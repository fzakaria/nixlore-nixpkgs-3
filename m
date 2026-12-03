From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus: init at 0.2026.12.13.c2ee748
Date: Thu, 03 Dec 2026 17:34:59 +0000
Message-ID: <595697.rc4788792481@nixpkgs.nixlore.dev>
In-Reply-To: <595697.patch.d587d974afab@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev> <595697.patch.d587d974afab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#discussion_r4788792481
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203173459.zkcqKFbAsT0-VM-H1kBmRvasHgFSQK8Ri-2zZPP3RKU@z>

> diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +  passthru = {
> +    z3 = z3';
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (nix-update-script {
> +        extraArgs = [
> +          "--version-regex"
> +          "^release/(\\d+\\.\\d{4}\\.\\d{2}\\.\\d{2}\\.[0-9a-f]{7})$"

Nit: use `"--version-regex=^...$"` to not split up the arguments. I think you can do `"--package=X"` for `cargoBuildFlags` too.

Also, I'd relax the regex to `^release/([0-9.]+\\.[0-9a-f]+)$` (or even `^release/([0-9a-f.]+)$`) since upstream deciding to use a slightly different version scheme isn't off the table.
