From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sun, 31 May 2020 10:22:43 +0000
Message-ID: <76542.c636451347@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-636451347
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] now I have to do the concat manually in 10+ locations throughout my config.

Good point. Maybe we should add an option like `networking.fqdn` with `readOnly = true;` to simplify this?

> The release notes also don't really mention how to migrate configs to comply to the new requirements (e.g. the rlnotes item doesn't even list `networking.domain`).

Right, seems like we forgot this in the second item. I can open a followup PR (probably in a few days, if no one else does this before then).
