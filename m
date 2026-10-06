From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnxlink: init at 2026.9.0, with its python dependencies
Date: Tue, 06 Oct 2026 07:36:23 +0000
Message-ID: <570735.rc4192711769@nixpkgs.nixlore.dev>
In-Reply-To: <570735.r5425218489@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev> <570735.r5425218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#discussion_r4192711769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006073623.XVYvvRDj69ViJmWwQOrrGEIKAehsN1SftY3tAsA5WkQ@z>

> diff --git a/pkgs/development/python-modules/pyamdgpuinfo/default.nix b/pkgs/development/python-modules/pyamdgpuinfo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "pyamdgpuinfo";
> +  version = "2.1.8";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchPypi {

```suggestion
  # ...
  src = fetchPypi {
```
Add justification for why we are using `fetchPypi` and not `fetchFromGitHub`.
