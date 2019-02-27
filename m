From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Wed, 27 Feb 2019 20:23:06 +0000
Message-ID: <56323.rc260928424@nixpkgs.nixlore.dev>
In-Reply-To: <56323.patch.300ca8132b30@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.patch.300ca8132b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r260928424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -1,72 +1,27 @@
> [...]
> -    inherit version;
> +rec {
> +  ansible = python3Packages.toPythonApplication python3Packages.ansible;
> +
> +  ansible_2_7 = ansible;
>  
> -    outputs = [ "out" "man" ];
> +  ansible_2_6 = python3Packages.ansible.overridePythonAttrs(old: rec {

```suggestion
  ansible_2_6 = with python3Packages toPythonApplication (ansible.overridePythonAttrs (old: rec {
```
Not sure if the added parantheses is necessary.
