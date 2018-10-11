From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: Use fetchFromGitHub instead of fetchurl
Date: Thu, 11 Oct 2018 16:47:03 +0000
Message-ID: <48044.rc224522794@nixpkgs.nixlore.dev>
In-Reply-To: <48044.patch.b7d587fff77a@nixpkgs.nixlore.dev>
References: <48044@nixpkgs.nixlore.dev> <48044.patch.b7d587fff77a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48044#discussion_r224522794
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pingtcp/default.nix b/pkgs/tools/networking/pingtcp/default.nix
> @@ -1,14 +1,15 @@
> [...]
>  
> -  # This project uses git submodules, which fetchFromGitHub doesn't support:
> -  src = fetchgit {
> +  src = fetchFromGitHub {
> +    owner = "LanetNetwork";
> +    repo = "pingtcp";
>      sha256 = "1cv84n30y03s1b83apxxyn2jv5ss1pywsahrfrpkb6zcgzzrcqn8";
>      rev = "refs/tags/v${version}";

The `rev` here is wrong. It should be just `"v${version}"`
Check the SHA hash too.
