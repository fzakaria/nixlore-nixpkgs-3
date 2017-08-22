From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Tue, 22 Aug 2017 18:50:44 +0000
Message-ID: <28476.rc134570166@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134567416@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134567416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134570166
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +          The directory where Airsonic will create files.
> +          Make sure it is writable.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.string;
> +        default = "0.0.0.0";

My reason being that by default you can login with user/password "admin", and the only way to change those credentials is by running the service. So it should not be exposed to the world until it's fully configured.
