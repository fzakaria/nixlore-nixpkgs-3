From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 15:53:02 +0000
Message-ID: <65397.rc309772461@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309772461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +
> +    mainDomain = mkOption {
> +      type = nullOr str;
> +      default = null;
> +      example = "lists.example.org";
> +      description = ''
> +        Main domain to be used in sympa.conf.
> +        If null, one of the <option>domains</option> is chosen for you.

`<literal>null</literal>` and `<option>services.sympa.domains</option>` for potential cross-linking
