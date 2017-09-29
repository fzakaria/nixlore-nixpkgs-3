From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encrypted devices: add label set assertion
Date: Fri, 29 Sep 2017 14:14:38 +0000
Message-ID: <29651.rc141879018@nixpkgs.nixlore.dev>
In-Reply-To: <29651.patch.6a5eb971bfa0@nixpkgs.nixlore.dev>
References: <29651@nixpkgs.nixlore.dev> <29651.patch.6a5eb971bfa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29651#discussion_r141879018
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/encrypted-devices.nix b/nixos/modules/tasks/encrypted-devices.nix
> @@ -56,6 +56,13 @@ in
>    };
>  
>    config = mkIf anyEncrypted {
> +    assertions = map (dev: {
> +      assertion = dev.label != null;

Correct me if I'm wrong, but shouldn't be **dev.encrypted.label** instead?
