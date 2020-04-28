From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] openldap: add patch for CVE-2020-12243
Date: Tue, 28 Apr 2020 21:46:23 +0000
Message-ID: <86250.rc416943577@nixpkgs.nixlore.dev>
In-Reply-To: <86250.patch.9099e36c790b@nixpkgs.nixlore.dev>
References: <86250@nixpkgs.nixlore.dev> <86250.patch.9099e36c790b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86250#discussion_r416943577
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -8,6 +8,14 @@ stdenv.mkDerivation rec {
>      sha256 = "0k87qra4kirb6xgja4q1jyw6piwb9v8b8g6gkxq4plawmgy3ylnr";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "cve-2020-12243.patch";

```suggestion
      name = "CVE-2020-12243.patch";
```
