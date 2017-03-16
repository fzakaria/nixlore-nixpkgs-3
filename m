From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irker: init at 2017-02-12
Date: Thu, 16 Mar 2017 22:56:03 +0000
Message-ID: <23963.rc106550886@nixpkgs.nixlore.dev>
In-Reply-To: <23963.rc106546033@nixpkgs.nixlore.dev>
References: <23963@nixpkgs.nixlore.dev> <23963.rc106546033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23963#discussion_r106550886
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/irkerd.nix b/nixos/modules/services/misc/irkerd.nix
> @@ -0,0 +1,67 @@
> [...]
> +      description = "Nick to use for irker";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.irkerd = {
> +      description = "Internet Relay Chat (IRC) notification daemon";
> +      requires = [ "network.target" ];

I had the same thought (at least regarding using `after`), but went with `requires` since that's what their provided systemd service file does.  I'm not sure what the exact semantic differences are between the two, and since it seems `after` is the common situation I'd default to using that unless there's a good reason for the other?  Anyway I'll update accordingly shortly.
