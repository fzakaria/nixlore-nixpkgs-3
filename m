From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Mon, 26 Feb 2018 07:11:25 +0000
Message-ID: <35380.rc170508126@nixpkgs.nixlore.dev>
In-Reply-To: <35380.patch.411b7869d2d8@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev> <35380.patch.411b7869d2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#discussion_r170508126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -81,7 +59,7 @@ in with localPython.pkgs; buildPythonApplication rec {
>    doCheck = false;
>  
>    propagatedBuildInputs = [
> -    blessed botocore cement colorama docker dockerpty docopt pathspec pyyaml
> +    blessed botocore cement colorama dockerpty docopt pathspec pyyaml

Maybe you could add a comment
```
# FIXME: Add optional docker dependency, which requires requests >= 2.14.2.
# Otherwise, awsebcli will try to install it using pip.
```
