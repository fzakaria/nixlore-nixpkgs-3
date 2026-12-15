From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] k3s: update all packages
Date: Tue, 15 Dec 2026 21:03:48 +0000
Message-ID: <601924.rc4936752257@nixpkgs.nixlore.dev>
In-Reply-To: <601924.patch.7aaf143d1709@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev> <601924.patch.7aaf143d1709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924#discussion_r4936752257
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215210348.RnTCR1iyWy_l1gXSrM-pyVkZqzpo6uPazz82a4TNF7A@z>

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -12,7 +12,9 @@ let
>    extraArgs = removeAttrs args [ "callPackage" ];
>  in
>  {
> -  k3s_1_34 = forVersions ./1_34/versions.nix;
> +  k3s_1_34 = (forVersions ./1_34/versions.nix).overrideAttrs {
> +    meta.knownVulnerabilities = [ "k3s_1_34 has reached end-of-life" ];

```suggestion
    meta.knownVulnerabilities = [ "k3s_1_34 has reached end-of-life on 2026-10-27" ];
```
IIRC for previous versions we included the EOL date, very much a nitpick though
