From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 00:32:15 +0000
Message-ID: <65283.rc310411651@nixpkgs.nixlore.dev>
In-Reply-To: <65283.r270522325@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.r270522325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310411651
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goserver/xsession-nixos-support.patch b/pkgs/applications/networking/remote/x2goserver/xsession-nixos-support.patch
> @@ -0,0 +1,22 @@
> [...]
> + 	# define a fallback... (should never be needed). The XSESSION_EXEC var gets set in
> + 	# X2Go's x2goruncommand script and can be used with obsolete switchdesk or with
> +@@ -232,7 +232,7 @@ elif [ -f /etc/redhat-release ] || [ -f /etc/gentoo-release ] || [ -f /etc/SUSE-
> + 	#	exec /bin/bash -c "exec -l \"$SHELL\" -c \"$SWITCHDESKPATH/Xclients.${XSESSION_EXEC}\""
> + 	#fi
> + 
> +-	exec $CK_XINIT_SESSION $SSH_AGENT /bin/bash -c "exec -l \"$SHELL\" -c \"$STARTUP\""
> ++	exec $CK_XINIT_SESSION $SSH_AGENT /run/current-system/sw/bin/bash -c "exec -l \"$SHELL\" -c \"$STARTUP\""

Wouldn't this patch make x2goserver fail on other distros? Nixpkgs packages need to be distro-agnostic
