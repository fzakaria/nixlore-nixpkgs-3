From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 15 Feb 2020 14:15:26 +0000
Message-ID: <75800.rc379833962@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc379352145@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc379352145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r379833962
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch b/pkgs/os-specific/linux/iwd/0001-agent-network_connect_psk-check-if-the-config-file-f.patch
> @@ -0,0 +1,60 @@
> [...]
> ++++ b/src/network.c
> +@@ -843,8 +843,21 @@ static struct l_dbus_message *network_connect_psk(struct network *network,
> +
> + 	l_debug("ask_passphrase: %s",
> + 		network->ask_passphrase ? "true" : "false");
> +-
> + 	if (network->ask_passphrase) {
> ++		char *store_dir = getenv("NIX_STORE_DIR");

Is there any config option for this I'm missing?
