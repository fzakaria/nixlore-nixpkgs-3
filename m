From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: Use overridePythonAttrs to get the right name attribute
Date: Sun, 22 Mar 2020 06:04:05 +0000
Message-ID: <83107.rc396058045@nixpkgs.nixlore.dev>
In-Reply-To: <83107.patch.140309ded101@nixpkgs.nixlore.dev>
References: <83107@nixpkgs.nixlore.dev> <83107.patch.140309ded101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83107#discussion_r396058045
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -5,7 +5,7 @@ rec {
>  
>    ansible_2_9 = python3Packages.toPythonApplication python3Packages.ansible;
>  
> -  ansible_2_8 = with python3Packages; toPythonApplication (python3Packages.ansible.overrideAttrs(old: rec {
> +  ansible_2_8 = with python3Packages; toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {

Why not this:
```suggestion
  ansible_2_8 = with python3Packages; toPythonApplication (ansible.overridePythonAttrs (old: rec {
```
