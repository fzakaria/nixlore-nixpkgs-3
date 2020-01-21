From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Tue, 21 Jan 2020 14:24:53 +0000
Message-ID: <72374.rc369029759@nixpkgs.nixlore.dev>
In-Reply-To: <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
References: <72374@nixpkgs.nixlore.dev> <72374.patch.e2ad8ef8cf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374#discussion_r369029759
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tpm2-pkcs11/0001-configure-ac-version.patch b/pkgs/misc/tpm2-pkcs11/0001-configure-ac-version.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -26,7 +26,7 @@
> + #;**********************************************************************;
> + 
> + AC_INIT([tpm2-pkcs11],
> +-  [m4_esyscmd_s([git describe --tags --always --dirty])],
> ++  [git-VERSION],

This patch is required to avoid calling git commands on the fetched tarball.
