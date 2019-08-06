From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:24:26 +0000
Message-ID: <65397.rc310840283@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309776467@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309776467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310840283
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +          The password corresponding to <option>database.user</option>.
> +          Warning: this is stored in cleartext in the Nix store!
> +          Use <option>database.passwordFile</option> instead.
> +        '';
> +      };
> +
> +      passwordFile = mkOption {
> +        type = nullOr path;

Hmm, good point! 
There are 14 more instances of `passwordFile` declared as `nullOr path` in current nixpkgs, should these be changed as well?
