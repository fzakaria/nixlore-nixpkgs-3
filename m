From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add dataDir option
Date: Sun, 25 Feb 2018 13:49:25 +0000
Message-ID: <35540.rc170453678@nixpkgs.nixlore.dev>
In-Reply-To: <35540.patch.da0d428745d7@nixpkgs.nixlore.dev>
References: <35540@nixpkgs.nixlore.dev> <35540.patch.da0d428745d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35540#discussion_r170453678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -318,7 +324,8 @@ in
>        serviceConfig = {
>          User = "prosody";
>          Type = "forking";
> -        PIDFile = "/var/lib/prosody/prosody.pid";
> +        RuntimeDirectory = [ "prosody" ];

If I'm not mistaken, this will create a directory `/run/prosody`, but you're using `/var/run/prosody`. See https://www.freedesktop.org/software/systemd/man/systemd.exec.html.
And please add a comment what the option does so others don't have to look it up.
