From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Math classes 1.0.7
Date: Tue, 31 Oct 2017 20:36:28 +0000
Message-ID: <30934.rc148120084@nixpkgs.nixlore.dev>
In-Reply-To: <30934.rc148107771@nixpkgs.nixlore.dev>
References: <30934@nixpkgs.nixlore.dev> <30934.rc148107771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30934#discussion_r148120084
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +
> +  name = "coq${coq.coq-version}-bignums";
> +
> +  src = fetchFromGitHub {
> +    owner = "coq";
> +    repo = "bignums";
> +    inherit rev sha256;

Yes it builds, the rev and sha256 are defined in an attribute set above that is imported using `with`.
