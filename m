From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Fri, 18 Dec 2026 10:40:49 +0000
Message-ID: <583340.rc4976261551@nixpkgs.nixlore.dev>
In-Reply-To: <583340.patch.1bc32879b20a@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.patch.1bc32879b20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4976261551
X-GitHub-Login: Guelakais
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

```suggestion
    host = 
    let
      # Checks for exactly 4 numbers between 0 and 255
      ipv4Regex = "^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$"; 
    in
    mkOption {
      type = lib.types.strMatching ipv4Regex;
      default = "127.0.0.1";
      example = "0.0.0.0";
      description = ''
        The host address which the LiteLLM server HTTP interface listens to.
      '';
    };
```
Nix isn't typesafe. I know. Just take it as an Idea
