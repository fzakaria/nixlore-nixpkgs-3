From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Sun, 28 Jul 2019 17:41:23 +0000
Message-ID: <65397.rc308011001@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc308010986@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc308010986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308011001
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/sympa/default.nix b/pkgs/servers/mail/sympa/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  };
> +
> +  configureFlags = [
> +    "--without-initdir"
> +    "--without-unitsdir"
> +    "--without-smrshdir"
> +
> +    "--with-lockdir=/run/lock"

Or something like `RuntimeDirectory = "lock/sympa"` in the systemd service and then `/run/lock/sympa` here.
