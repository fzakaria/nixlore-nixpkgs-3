From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 23 Aug 2019 11:57:30 +0000
Message-ID: <65706.rc317097853@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc317049847@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc317049847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r317097853
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -48,13 +34,138 @@ let
> [...]
> +    {
> +      options = {
> +        socket = mkOption {
> +          type = types.str;
> +          readOnly = true;
> +          description = ''
> +            Path to the unix socket file on which to accept FastCGI requests.
> +            <note><para>This option is read-only and managed by NixOS.</note></para>

:scream: 

Thank you for catching this! Big oops!
