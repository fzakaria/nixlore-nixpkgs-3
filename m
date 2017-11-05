From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [wip] Various GNOME 3.26 libraries: update
Date: Sun, 05 Nov 2017 15:51:59 +0000
Message-ID: <30371.c341983105@nixpkgs.nixlore.dev>
In-Reply-To: <30371@nixpkgs.nixlore.dev>
References: <30371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30371#issuecomment-341983105
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

json-glib seems to fail on i686 (which is a dependency of `wine`): https://hydra.nixos.org/build/63528827. The upstream issue https://gitlab.gnome.org/GNOME/json-glib/issues/27 looks like a test bug (https://gitlab.gnome.org/GNOME/json-glib/merge_requests/2) so I would just set `doCheck = !stdenv.isi686;` with a note to re-enable on upgrade.
