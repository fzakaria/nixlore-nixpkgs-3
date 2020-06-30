From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 02:34:46 +0000
Message-ID: <50891.rc447372310@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447372310
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +              <para><literal>AFSDB</literal> has two mandatory arguments;
> +              the requested AFS cell and the database server.</para>
> +
> +              <para><literal>SRV</literal> has five mandatory arguments; the
> +              requested service, a priority (int), a weight (int), a port (int), and
> +              a target.</para>
> +
> +              <para><literal>TXT</literal> has two mandatory arguments; the

You don't need all these `<para/>` tags, since they're inserted [automatically in text surrounded by two newlines](https://github.com/NixOS/nixpkgs/blob/0ef469a7eb19c39b30e57ea6cb610b0b2007835e/nixos/lib/make-options-doc/postprocess-option-descriptions.xsl).
