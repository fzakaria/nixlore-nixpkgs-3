From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Sat, 11 Jan 2020 22:13:27 +0000
Message-ID: <77483.rc365544801@nixpkgs.nixlore.dev>
In-Reply-To: <77483.patch.f64bcd6cca86@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev> <77483.patch.f64bcd6cca86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#discussion_r365544801
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -1,19 +1,16 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "containers";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "0v1hrlpnln0c976fb0k2ig4jv11qbyzf95z0wy92fd8r8in16rc1";
> -    fetchSubmodules = true;
> +  src = fetchurl {

```suggestion
  # source tagged at version will not build with correct version number, use release instead
  src = fetchurl {
```
