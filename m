From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Sun, 31 May 2020 21:06:48 +0000
Message-ID: <76542.c636530016@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-636530016
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, `networking.fqdn` might be an option - but I wonder what should be in there if `networking.domain` isn't set.

Good question. I initially thought the hostname and optionally (i.e. if set) the domain. Thinking more about it I would set it to `null` if the domain is `null` (then the type matches `networking.domain` and it should be obvious right away if the domain isn't set (the hostname cannot be null)). Does that sound ok? Another alternative might be to append e.g. `.localdomain` if `networking.domain` is null (a bit similar to `nss-myhostname`) but I don't think that's a good idea (there isn't a standard/definition for a default suffix AFAIK and we currently do not add such a fallback FQDN to `/etc/hosts`).
