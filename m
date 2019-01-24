From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Thu, 24 Jan 2019 20:50:36 +0000
Message-ID: <53463.rc250771591@nixpkgs.nixlore.dev>
In-Reply-To: <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r250771591
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +    targetUrl = mkOption {
> +      type = types.str;
> +      example = "s3://host:port/prefix";
> +      description = ''
> +        Target url to backup to. See
> +        <citerefentry><refentrytitle>duplicity</refentrytitle>
> +        <manvolnum>1</manvolnum></citerefentry> for supported urls.

I think it's worth adding the section name, so "See the URL FORMAT section in <citeref..." and the same for `include` and `exclude` (FILE SELECTION section)
