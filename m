From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] findnewest: init at 0.3
Date: Tue, 12 Mar 2019 14:39:45 +0000
Message-ID: <57435.rc264713054@nixpkgs.nixlore.dev>
In-Reply-To: <57435.patch.ce856648f561@nixpkgs.nixlore.dev>
References: <57435@nixpkgs.nixlore.dev> <57435.patch.ce856648f561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57435#discussion_r264713054
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/findnewest/default.nix b/pkgs/development/tools/misc/findnewest/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "findnewest-${version}";
> +  version = "0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "0-wiz-0";
> +    repo = "findnewest";

```suggestion
    repo = pname;
```
