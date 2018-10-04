From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: init at 0.7.3
Date: Thu, 04 Oct 2018 19:41:41 +0000
Message-ID: <47692.rc222802576@nixpkgs.nixlore.dev>
In-Reply-To: <47692.patch.78b9ab071322@nixpkgs.nixlore.dev>
References: <47692@nixpkgs.nixlore.dev> <47692.patch.78b9ab071322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47692#discussion_r222802576
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeval/default.nix b/pkgs/applications/networking/cluster/kubeval/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +in
> +
> +buildGoPackage rec {
> +  name = "kubeval-${version}";
> +  version = "0.7.3";
> +
> +  goPackagePath = "github.com/garethr/kubeval";
> +  src = fetchgit {

It is better to use fetchFromGithub (since it just downloads a tarball).
