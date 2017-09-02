From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Sat, 02 Sep 2017 07:57:14 +0000
Message-ID: <28428.rc136691507@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136691507
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  inherit (pkgs) fetchPypi buildPythonApplication;
> +
> +  localPythonPackageSet = python.override {
> +    packageOverrides = self: super: rec {
> +      colorama = super.colorama.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.3.7";
> +
> +        src = fetchPypi {

Note that `fetchPypi` is overridable, so you can write 
```
src = oldAttrs.src.override { inherit version; sha256 = "..."};
```
No need to change it, though.
