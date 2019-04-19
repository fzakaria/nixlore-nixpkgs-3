From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Fri, 19 Apr 2019 13:06:09 +0000
Message-ID: <58362.rc276981833@nixpkgs.nixlore.dev>
In-Reply-To: <58362.rc275137905@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.rc275137905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r276981833
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "4.8.1";
> +  pname = "cd-hit";
> +
> +  src = fetchFromGitHub {
> +    owner = "weizhongli";
> +    repo = pname;

Ok. Now, I now that I have to run the garbage-collector before doing a final check, because such an error could not be detected as the sources were already into my store...
