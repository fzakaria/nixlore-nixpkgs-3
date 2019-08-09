From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppclean: 2018-05-12 -> 0.13
Date: Fri, 09 Aug 2019 22:13:28 +0000
Message-ID: <66373.rc312663422@nixpkgs.nixlore.dev>
In-Reply-To: <66373.patch.33bd7a1ff561@nixpkgs.nixlore.dev>
References: <66373@nixpkgs.nixlore.dev> <66373.patch.33bd7a1ff561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66373#discussion_r312663422
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cppclean/default.nix b/pkgs/development/tools/cppclean/default.nix
> @@ -3,14 +3,14 @@
> [...]
> +  version = "v0.13";
>  
>    src = fetchFromGitHub {
>      owner  = "myint";
>      repo   = "cppclean";
> -    rev    = "e7da41eca5e1fd2bd1dddd6655e50128bb96dc28";
> -    sha256 = "0pymh6r7y19bwcypfkmgwyixrx36pmz338jd83yrjflsbjlriqm4";
> +    rev    = "${version}";

```suggestion
    rev    = "v${version}";
```
