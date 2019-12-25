From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pencil does not start due to "pango: Harfbuzz version too old"
Date: Wed, 25 Dec 2019 04:34:10 +0000
Message-ID: <76403.c568836300@nixpkgs.nixlore.dev>
In-Reply-To: <76403@nixpkgs.nixlore.dev>
References: <76403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76403#issuecomment-568836300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome2.pango` is just alias of `pango`. The issue is probably that `harfbuzz` is picked up from the binary package instead of the nixpkgs one, statically linked or some other weirdness. We should probably build from source but it is Electron app :scream_cat:

https://github.com/evolus/pencil/tree/development
