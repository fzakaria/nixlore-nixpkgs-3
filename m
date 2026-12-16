From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.11] k3s: update all packages
Date: Wed, 16 Dec 2026 19:30:28 +0000
Message-ID: <601924.rc4951925792@nixpkgs.nixlore.dev>
In-Reply-To: <601924.rc4936752257@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev> <601924.rc4936752257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924#discussion_r4951925792
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -12,7 +12,9 @@ let
>    extraArgs = removeAttrs args [ "callPackage" ];
>  in
>  {
> -  k3s_1_34 = forVersions ./1_34/versions.nix;
> +  k3s_1_34 = (forVersions ./1_34/versions.nix).overrideAttrs {
> +    meta.knownVulnerabilities = [ "k3s_1_34 has reached end-of-life" ];

Yes absolutely, thanks
