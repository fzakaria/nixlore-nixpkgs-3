From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: unstable-2019-07-31 -> 2.1.0
Date: Sat, 14 Sep 2019 16:56:05 +0000
Message-ID: <68757.rc324430441@nixpkgs.nixlore.dev>
In-Reply-To: <68757.patch.108d019e59b2@nixpkgs.nixlore.dev>
References: <68757@nixpkgs.nixlore.dev> <68757.patch.108d019e59b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68757#discussion_r324430441
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uhubctl/default.nix b/pkgs/tools/misc/uhubctl/default.nix
> @@ -3,21 +3,20 @@
> [...]
> +  version = "2.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "mvp";
>      repo = "uhubctl";
> -    rev = "1961aa02e9924a54a6219d16c61a0beb0d626e46";
> -    sha256 = "15mvqp1xh079nqp0mynh3l1wmw4maa320pn4jr8bz7nh3knmk0n1";
> +    rev = "refs/tags/v${version}";

shouldn't need tags prefix
```suggestion
    rev = "v${version}";
```
