From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Fri, 01 Sep 2017 12:01:18 +0000
Message-ID: <28428.rc136558463@nixpkgs.nixlore.dev>
In-Reply-To: <28428.rc136502268@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.rc136502268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136558463
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  inherit (localPythonPackageSet) pkgs;
> +  inherit (pkgs) fetchPypi buildPythonApplication;
> +
> +  localPythonPackageSet = python.override {
> +    packageOverrides = self: super: rec {
> +      docker = super.docker.overridePythonAttrs (oldAttrs: rec {
> +          pname = "docker-py";
> +          version = "1.7.2";

Thanks!
