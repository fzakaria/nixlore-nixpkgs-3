From: "firmero" <firmero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: refactor pnames and derivations headers
Date: Mon, 04 May 2020 11:30:31 +0000
Message-ID: <86430.c623409561@nixpkgs.nixlore.dev>
In-Reply-To: <86430@nixpkgs.nixlore.dev>
References: <86430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86430#issuecomment-623409561
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it is ok for now to use `2020-03-13-unstable` in the version?

I also don't know how to cope with schema of an extension. Can be copied to _/share/gsettings-schemas/$extension/glib-2.0/schemas_ using `glib.makeSchemaPath` to make schema global visible e.g. for _dconf-editor_ and similar utilities [(pull#discussion)](https://github.com/NixOS/nixpkgs/pull/86451#discussion_r419020702). Some recommendation?

Also nix files for gnome extensions doesn't seem to me consistent (e.g. prefix of pname is not always _gnome-shell-extension_, version field via let, and so on) and for novice who wants to take an inspiration and contribute it is not so kind.
