From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible: 2.8.4 -> 2.9.2
Date: Sun, 08 Dec 2019 10:18:12 +0000
Message-ID: <72844.rc355175197@nixpkgs.nixlore.dev>
In-Reply-To: <72844.patch.805582477c57@nixpkgs.nixlore.dev>
References: <72844@nixpkgs.nixlore.dev> <72844.patch.805582477c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72844#discussion_r355175197
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -1,9 +1,27 @@
>  { python3Packages, fetchurl }:
>  
>  {
> -  ansible = with python3Packages; toPythonApplication ansible;
> +  ansible_2_9 = with python3Packages; toPythonApplication ansible;
>  
> -  ansible_2_8 = with python3Packages; toPythonApplication ansible;
> +  ansible = with python3Packages; toPythonApplication (ansible.overridePythonAttrs(old: rec {

why don't we use an recursive attribute-set and say ansible = ansible_2_8; ?
