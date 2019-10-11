From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.3.1 -> 1.4.0
Date: Fri, 11 Oct 2019 16:22:12 +0000
Message-ID: <70469.rc334072024@nixpkgs.nixlore.dev>
In-Reply-To: <70469.rc331792245@nixpkgs.nixlore.dev>
References: <70469@nixpkgs.nixlore.dev> <70469.rc331792245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70469#discussion_r334072024
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -699,4 +699,11 @@ in {
>        };
>      };
>    };
> +
> +  imports = [
> +    (mkRemovedOptionModule ["services" "trusted_third_party_id_servers"] ''
> +      Since #5835 gives the homeserver the ability to do both of these things itself, as well as the requirement for it to choose an external, trusted identity server if it so chooses, the homeserver no longer needs to constrain which identity servers are chosen.

Oops, copy/paste error of mine, indeed it's `trusted_third_party_id_servers` instead of `trust_identity_server_for_password_resets`.
