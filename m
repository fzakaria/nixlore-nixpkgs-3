From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meh: init at 0.3
Date: Sat, 18 Mar 2017 23:18:58 +0000
Message-ID: <24027.rc106793765@nixpkgs.nixlore.dev>
In-Reply-To: <24027.patch.78a0bdfa98f2@nixpkgs.nixlore.dev>
References: <24027@nixpkgs.nixlore.dev> <24027.patch.78a0bdfa98f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24027#discussion_r106793765
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meh/default.nix b/pkgs/applications/graphics/meh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "meh-0.3";
> +
> +  src = fetchFromGitHub {
> +	 owner = "jhawthorn";
> +	 repo = "meh";
> +     rev = "4ab1c75f97cb70543db388b3ed99bcfb7e94c758";

You can probably do `rev = "v0.3"` here. For convenience, consider factoring out a dedicated version attribute, to be reused in `name` and `rev`.
