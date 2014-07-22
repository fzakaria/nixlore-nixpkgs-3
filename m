From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privoxy: upstart to systemd conversion, actions file editing
Date: Tue, 22 Jul 2014 18:44:14 +0000
Message-ID: <3344.c49782578@nixpkgs.nixlore.dev>
In-Reply-To: <3344@nixpkgs.nixlore.dev>
References: <3344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3344#issuecomment-49782578
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually it's better to modify config files through nixos, rather than modifying files manually under /var/lib/privoxy, because then you get rollback, nixops deployment etc. for free. A list of configFiles to be iinked under /etc would be the best, together with the default ones.

Nagios does something similar.

Also what if one does not want the default rules you set in the config file?
