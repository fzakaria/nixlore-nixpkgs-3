From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: 10.0.1 -> 10.3.2
Date: Sat, 07 Dec 2019 23:31:59 +0000
Message-ID: <73613.rc355149805@nixpkgs.nixlore.dev>
In-Reply-To: <73613.patch.0709d4eb320a@nixpkgs.nixlore.dev>
References: <73613@nixpkgs.nixlore.dev> <73613.patch.0709d4eb320a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73613#discussion_r355149805
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azcopy/default.nix b/pkgs/development/tools/azcopy/default.nix
> @@ -1,20 +1,29 @@
> [...]
> -  goDeps= ./deps.nix;
> +  version = "10.3.2";
> +  revision = "v10.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "Azure";
>      repo = "azure-storage-azcopy";
>      rev = revision;

```suggestion
     rev = "v${version}";
```
and remove the `revision` above
