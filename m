From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 01:20:31 +0000
Message-ID: <73372.rc346086246@nixpkgs.nixlore.dev>
In-Reply-To: <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev> <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372#discussion_r346086246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -834,6 +834,8 @@ in {
>  
>    outcome = callPackage ../development/python-modules/outcome {};
>  
> +  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {};

```suggestion
  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {
    inherit (pkgs) libxml2;
  };
```
