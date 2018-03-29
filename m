From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Thu, 29 Mar 2018 08:23:10 +0000
Message-ID: <32960.rc177983929@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc177959905@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc177959905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r177983929
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -61,12 +62,38 @@ let
> [...]
> +
> +    blocklist = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Allow users to block communications with other users";
>      };
>  
> +    vcard = mkOption {

Every option in `moduleOpts` is automatically converted  to lua and added to the config file at https://github.com/NixOS/nixpkgs/pull/32960/files#diff-d51fea555a73d3c752f162a7a433c498R442 so they don't need to be explicitly mentioned anywhere else in the module, avoiding loads of boilerplate code. Note that this mechanism was already in place before this PR, in case that caused the confusion. :wink:
