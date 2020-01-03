From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garden-runc: init at 1.17.1
Date: Fri, 03 Jan 2020 13:56:38 +0000
Message-ID: <60071.rc362816552@nixpkgs.nixlore.dev>
In-Reply-To: <60071.patch.3a04b5ff648d@nixpkgs.nixlore.dev>
References: <60071@nixpkgs.nixlore.dev> <60071.patch.3a04b5ff648d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60071#discussion_r362816552
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  nstar = callPackage ./nstar.nix { inherit garden_src; };
> +  init = callPackage ./init.nix { inherit garden_src; };
> +  grootfs = callPackage ./grootfs/default.nix {};
> +
> +  gdn =
> +    stdenv.mkDerivation rec {
> +      name = "garden-runc";

```suggestion
      pname = "garden-runc";
```
