From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at unstable-2019-10-25
Date: Thu, 05 Dec 2019 22:31:24 +0000
Message-ID: <75064.rc354581489@nixpkgs.nixlore.dev>
In-Reply-To: <75064.patch.4c510b2a9f5b@nixpkgs.nixlore.dev>
References: <75064@nixpkgs.nixlore.dev> <75064.patch.4c510b2a9f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75064#discussion_r354581489
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pcre
> +, perl
> +, openssl
> +, cryptsetup}:
> +
> +stdenv.mkDerivation rec {
> +  name = "pam_gnupg-${rev}";
> +  rev = "363a50820fc00d6af6f6c01b87bacab51b67cda7";

this should read:

```
pname = "pam_gnupg";
version = "unstable-2019-10-25";
```
