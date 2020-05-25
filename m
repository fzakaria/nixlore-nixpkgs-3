From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Mon, 25 May 2020 13:34:53 +0000
Message-ID: <76542.c633575762@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-633575762
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yes, unfortunately there aren't any clear/strict restrictions here, only some recommendations. Using the formal definition of DNS labels, which is is actually only the preferred syntax, seemed a good idea (even if it's basically just a recommendation and DNS depends on "hacks" like `_` (SRV records) and `\.` (dots in labels)).

But I don't have a strong opinion here. If you want we can allow underscores as well (ideally only inside of the name to keep the regexp simple).
**Edit:** Or if we want only minimal restrictions we could only forbid dots (which is the main thing we care about here).
(**Edit2:** Tough being more strict here could result in fewer unexpected problems, e.g. due to bugs in applications or incorrect implementations.)
