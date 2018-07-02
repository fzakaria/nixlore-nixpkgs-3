From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Mon, 02 Jul 2018 23:06:12 +0000
Message-ID: <42748.rc199644619@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199644619
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,412 @@ let
> [...]
> +              <para>The name of public X.509 certificate (chain) file in PEM format
> +              for this policy to be found in the <option>baseDirectory</option>,
> +              or the absolute path to the certificate file. It is mandatory
> +              that a certificate can be found or generated.</para>
> +
> +              <para>The public certificate is required to be duplicated to the
> +              directory holding trusted certificates as defined by the
> +              <option>trustedDir</option> option.</para>

The Nix manual wraps all `description` fields with a `<para></para>` already, so you can (and have to) remove the first `<para>` and the last `</para>` to make it work. Use `nix-build nixos/release.nix -A manual.x86_64-linux` to check that the manual builds. It also produces `result/share/doc/nixos/options.html` you can view in a browser to see what the rendered description looks like.
