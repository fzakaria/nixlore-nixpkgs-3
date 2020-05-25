From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 13:12:36 +0000
Message-ID: <76542.c633565895@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633565895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, when filtering which hostnames come from DHCP on some [routers](https://turris.cz) (mostly SOHO), we found that it's not rare to use underscore inside the names, and it seems tolerated (only our code was blocking it).

EDIT: DNS protocol by itself allows even zero bytes, so the restrictions come more from domain registries (and thus per-zone... and noone will really restrict what happens inside your zone).
