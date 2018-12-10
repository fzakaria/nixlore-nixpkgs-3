From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add gnome wayland support
Date: Mon, 10 Dec 2018 09:46:25 +0000
Message-ID: <44497.c445753167@nixpkgs.nixlore.dev>
In-Reply-To: <44497@nixpkgs.nixlore.dev>
References: <44497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44497#issuecomment-445753167
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a much simpler fix for `gnome-session`: simply wrap `libexec/gnome-session-binary` instead of `bin/gnome-session`, that way sourcing the profile in `gnome-session` won't clobber the wrapping environment.

Reran the tests, will merge later today if no one has any objections.
