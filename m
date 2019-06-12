From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: init at 2019.06.11
Date: Wed, 12 Jun 2019 00:11:14 +0000
Message-ID: <62978.rc292705870@nixpkgs.nixlore.dev>
In-Reply-To: <62978.patch.8fb4a6a55588@nixpkgs.nixlore.dev>
References: <62978@nixpkgs.nixlore.dev> <62978.patch.8fb4a6a55588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62978#discussion_r292705870
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/amp/default.nix b/pkgs/applications/editors/amp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  name = "amp";
> +  # The latest release (0.5.2) does not compile, so we use a git snapshot instead.
> +  version = "2019.06.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "jmacdonald";
> +    repo = "amp";

`repo = pname;` is a fairly common thing to do here.
