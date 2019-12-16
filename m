From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Another batch of Python 2 removals
Date: Mon, 16 Dec 2019 00:07:57 +0000
Message-ID: <75668.rc358017589@nixpkgs.nixlore.dev>
In-Reply-To: <75668.rc357945246@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev> <75668.rc357945246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668#discussion_r358017589
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16545,7 +16545,9 @@ in
>      python = python3;
>    };
>  
> -  libsemanage = callPackage ../os-specific/linux/libsemanage { };
> +  libsemanage = callPackage ../os-specific/linux/libsemanage {
> +    python = python3;
> +  };

for most usages of python outside of python-modules, you generally want to parameterize python like this incase you need to override package versions, or if you want to test with a different version of python
