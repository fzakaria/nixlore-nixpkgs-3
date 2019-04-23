From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 13:56:02 +0000
Message-ID: <55413.rc277690029@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277510905@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277510905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277690029
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      description = ''
> +        Group under which ${description} runs.
> +      '';
> +    };
> +
> +    dataFolder = mkOption {
> +      type = str;
> +      default = "/var/lib/bitwarden_rs";

Thanks for the confirmation. I have added an assertion to make clear to users that this is now the case, so that changes to `config.dataFolder` are not silently ignored.
