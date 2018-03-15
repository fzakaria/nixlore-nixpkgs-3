From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Locally pin deps, enable tests
Date: Thu, 15 Mar 2018 11:46:28 +0000
Message-ID: <37094.rc174755700@nixpkgs.nixlore.dev>
In-Reply-To: <37094.patch.488835ec6e8f@nixpkgs.nixlore.dev>
References: <37094@nixpkgs.nixlore.dev> <37094.patch.488835ec6e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37094#discussion_r174755700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -1,29 +1,60 @@
> [...]
> -  src = fetchPypi {
> +  src = newPython.pkgs.fetchPypi {
>      inherit pname version;
>      sha256 = "1k1r401bc9fgmhd5n5f29mjcn346r3zdrm7p28nwpr2r2p3fslrl";
>    };
>  
> -  propagatedBuildInputs = [
> +  buildInputs = with newPython.pkgs; [

`checkInputs`
