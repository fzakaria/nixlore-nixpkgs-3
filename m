From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PPTP VPN connection doesn't work on nixos-unstable's Gnome-shell
Date: Sat, 18 Feb 2017 23:00:36 +0000
Message-ID: <22947.c280881735@nixpkgs.nixlore.dev>
In-Reply-To: <22947@nixpkgs.nixlore.dev>
References: <22947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22947#issuecomment-280881735
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Connection tracking is now disabled by default in newer kernels.

You now have to add the following:
```
networking.firewall.autoLoadConntrackHelpers = true;
```

See 8d5a4c53b8734b1fc10ab4acdcba28451b836fd9 and 8322a12ef2ce6ea5a239b2221aa6f9a2fe84d904
