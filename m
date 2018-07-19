From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pssh: ensure runtime dependencies are propagated
Date: Thu, 19 Jul 2018 19:19:34 +0000
Message-ID: <43820.rc203842228@nixpkgs.nixlore.dev>
In-Reply-To: <43820.patch.107f61c98cec@nixpkgs.nixlore.dev>
References: <43820@nixpkgs.nixlore.dev> <43820.patch.107f61c98cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43820#discussion_r203842228
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pssh/default.nix b/pkgs/tools/networking/pssh/default.nix
> @@ -20,6 +20,8 @@ pythonPackages.buildPythonApplication rec {
>      done
>    '';
>  
> +  propagatedBuildDependencies = [ openssh rsync ];

that would be called `propagatedBuildInputs` - and given these two are already specified explicitly in `bin/*` after `postPatch`, they should be [automatically added as runtime dependencies](https://nixos.org/nix/manual/#ssec-derivation):

> If the build was successful, Nix scans each output path for references to input paths by looking for the hash parts of the input paths. Since these are potential runtime dependencies, Nix registers them as dependencies of the output paths.
