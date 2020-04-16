From: "mhussaincov" <mhussaincov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Thu, 16 Apr 2020 15:07:16 +0000
Message-ID: <30760.c614711747@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-614711747
X-GitHub-Login: mhussaincov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi again,
also to inhance mate's accessibility settings a file must be created named what ever you wish,
access.sh, accessibility.sh who cares,
but it must have the folowing content in it,
i'm currently on debian so ajust to nixos,



if [ "x$DESKTOP_SESSION" = "xmate" ] || [ "x$XDG_SESSION_DESKTOP" = "xmate" ]; then
	# Ensure GTK accessibility modules are active.
	if [ -z "$GTK_MODULES" ] ; then
		GTK_MODULES=gail:atk-bridge
	else
		GTK_MODULES="$GTK_MODULES:gail:atk-bridge"
	fi
	export GTK_MODULES
fi

that file needs to be made executable,
I hope this also helps,
Majid
