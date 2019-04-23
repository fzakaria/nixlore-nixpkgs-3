From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 13:20:19 +0000
Message-ID: <55413.rc277672045@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc277510905@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc277510905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277672045
X-GitHub-Login: aanderse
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

@msteen Yes, for a service like this I suggest hard coding the data directory as that seems to work for almost every other Linux distribution out there. If the user has a really exotic use case then symlinks should more than suffice.
