From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rosie init at unstable 2020-01-11
Date: Wed, 15 Jan 2020 17:26:08 +0000
Message-ID: <77777.rc367006700@nixpkgs.nixlore.dev>
In-Reply-To: <77777.patch.51e137bbdc38@nixpkgs.nixlore.dev>
References: <77777@nixpkgs.nixlore.dev> <77777.patch.51e137bbdc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77777#discussion_r367006700
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rosie/default.nix b/pkgs/tools/text/rosie/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, libbsd
> +, readline
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rosie";
> +  version = "unstable-2020-01-11";
> +  src = fetchgit {

Perhaps replace `fetchgit` with `fetchFromGitLab`, as that's generally faster than a `git clone` as `fetchgit` does.
