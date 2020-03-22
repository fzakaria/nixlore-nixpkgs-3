From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: Use overridePythonAttrs to get the right name attribute
Date: Sun, 22 Mar 2020 06:10:44 +0000
Message-ID: <83107.rc396058337@nixpkgs.nixlore.dev>
In-Reply-To: <83107.rc396058045@nixpkgs.nixlore.dev>
References: <83107@nixpkgs.nixlore.dev> <83107.rc396058045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83107#discussion_r396058337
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

I guess could also be this:
```suggestion
  ansible_2_8 = python3Packages.toPythonApplication (python3Packages.ansible.overridePythonAttrs (old: rec {
```
because
```
nix-repl> with { x = 5; }; with { x = 6; }; x
6

nix-repl> let x = 5; in with { x = 6; }; x    
5

nix-repl> (rec { x = 5; y = with { x = 6; }; x; }).y
5
```
But because that asks to incorrectly refactor it, we could remove `ansible` attribute from the `pkgs/tools/admin/ansible/default.nix` and define it in the `all-packages.nix` instead. Then `with python3Packages;` will work fine.
