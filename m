From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 11:06:51 +0000
Message-ID: <75435.rc426247926@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.8c9dc6df6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426247926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpam-wrapper/default.nix b/pkgs/development/libraries/libpam-wrapper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.1.3";
> +  pname = "libpam-wrapper";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.com";
> +    owner = "cwrap";
> +    repo = "pam_wrapper";
> +    rev = "ab2d90c6def33888db86755e23f3c12d417e187f";

Using tags is easier to update:

```suggestion
    rev = "pam_wrapper-${version}";
```
