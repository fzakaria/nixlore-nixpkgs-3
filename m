From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.3.1 -> 1.4.0
Date: Sat, 05 Oct 2019 15:14:31 +0000
Message-ID: <70469.rc331750082@nixpkgs.nixlore.dev>
In-Reply-To: <70469.patch.372422390fb9@nixpkgs.nixlore.dev>
References: <70469@nixpkgs.nixlore.dev> <70469.patch.372422390fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70469#discussion_r331750082
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -552,16 +551,6 @@ in {
>            accessible to anonymous users.
>          '';
>        };
> -      trusted_third_party_id_servers = mkOption {

Please use `mkRemovedOptionModule` here with some instructions what to use instead, otherwise it might be pretty confusing if one option simply went missing :)
