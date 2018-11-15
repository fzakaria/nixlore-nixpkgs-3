From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak hg-git
Date: Thu, 15 Nov 2018 14:17:54 +0000
Message-ID: <50401.rc233857646@nixpkgs.nixlore.dev>
In-Reply-To: <50401.patch.5177624a59e5@nixpkgs.nixlore.dev>
References: <50401@nixpkgs.nixlore.dev> <50401.patch.5177624a59e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50401#discussion_r233857646
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
> @@ -3,19 +3,39 @@
> [...]
> -    sha256 = "08kw1sj3sq1q1571hwkc51w20ks9ysmlg93pcnmd6gr66bz02dyn";
> +    sha256 = "13hbm0ki6s88r6p65ibvrbxnskinzdz0m9gsshb8s571p91ymfjn";
>    };
>  
>    propagatedBuildInputs = [ dulwich ];
> +  patches = [
> +    # Needs patch to work with Mercurial 4.8
> +    # https://bitbucket.org/durin42/hg-git/issues/264/unexpected-keyword-argument-createopts-hg

Can you use?
```nix
fetchpatch {
  url = "https://bitbucket.org/rsalmaso/hg-git/commits/a778506fd4be0bf1afa75755f6ee9260fa234a0f/raw";
  sha256 = "<insert-sha-sum>";
}
```
