From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 21 Apr 2020 19:27:14 +0000
Message-ID: <85567.rc412431498@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc411476148@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc411476148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r412431498
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -708,8 +708,30 @@ in
> [...]
> +        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = mkDefault true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        PrivateMounts = true;
> +        # System Call Filtering
> +        SystemCallArchitectures = "native";

yes. We need more tests to ensure things are not broken.
