From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Fri, 01 Sep 2017 05:38:23 +0000
Message-ID: <28428.rc136502268@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136502268
X-GitHub-Login: FRidh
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

note that you will have to update `name` as well yourself
