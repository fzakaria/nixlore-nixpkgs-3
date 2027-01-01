From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Fri, 01 Jan 2027 11:11:36 +0000
Message-ID: <583340.rc5116195480@nixpkgs.nixlore.dev>
In-Reply-To: <583340.rc4976261551@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.rc4976261551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r5116195480
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix b/modules/generic/pkgs/by-name/li/litellm/commands/litellm.nix
> @@ -0,0 +1,68 @@
> [...]
> +    host = mkOption {
> +      type = types.str;
> +      default = "127.0.0.1";
> +      example = "0.0.0.0";
> +      description = ''
> +        The host address which the LiteLLM server HTTP interface listens to.
> +      '';
> +    };

I wouldn't restrict it to an IPv4 address. `::1` or `localhost` both seem valid options.
