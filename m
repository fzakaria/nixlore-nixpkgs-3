From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix helm version
Date: Tue, 13 Nov 2018 09:15:34 +0000
Message-ID: <50299.rc232951240@nixpkgs.nixlore.dev>
In-Reply-To: <50299.patch.53c2b51cf56e@nixpkgs.nixlore.dev>
References: <50299@nixpkgs.nixlore.dev> <50299.patch.53c2b51cf56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50299#discussion_r232951240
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

The problem about this option is that the checksum can break at any time git decides to change their .git directory layout. Therefore we want to avoid it at all cost.
I would suggest to either write a script instead that generates this information automatically,
like here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/radare2/default.nix#L92

Or just set the version only, which might be enough in most cases.
