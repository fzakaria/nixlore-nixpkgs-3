From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] gnome3.tracker: 2.1.6 -> 2.1.8
Date: Thu, 18 Apr 2019 10:41:21 +0000
Message-ID: <59788.c484447807@nixpkgs.nixlore.dev>
In-Reply-To: <59788@nixpkgs.nixlore.dev>
References: <59788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59788#issuecomment-484447807
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Characters issue is caused by the same thing https://github.com/NixOS/nixpkgs/issues/31168 is – the entry point is in `/share`, so if we wrap the `/bin` executable, it will not apply to the service or search provider, and what is more, it will break the gresource lookup (as described in the issue, scripts on Linux do not respect `-a` argument of `exec`). For that reason we would also need to change the JS file like in https://github.com/jtojnar/nixpkgs/commit/910d8e49c355308778998f5bbca33e542d8cedce (the files were renamed, but it should work with minor tweaks), or do what Polari does: https://gitlab.gnome.org/GNOME/gnome-characters/issues/29.
