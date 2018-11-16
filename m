From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix helm version
Date: Fri, 16 Nov 2018 10:50:10 +0000
Message-ID: <50299.rc234163487@nixpkgs.nixlore.dev>
In-Reply-To: <50299.rc232951240@nixpkgs.nixlore.dev>
References: <50299@nixpkgs.nixlore.dev> <50299.rc232951240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50299#discussion_r234163487
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -1,14 +1,14 @@
> [...]
> -    owner = "helm";
> -    repo = "helm";
> +  src = fetchgit {
> +    url = "https://www.github.com/helm/helm.git";
>      rev = "v${version}";
> -    sha256 = "1z810a6mxyrrw4i908dip8aqsj95c0kmv6xpb1wwhskg1zmf85wk";
> +    sha256 = "1jjyyidffls0yzi00p7icg19f10wdrmcgb52migdy4kv2chvmrah";
> +    leaveDotGit = "true";

Better doing that manually then going through the `leaveDotGit` hell.
