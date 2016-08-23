From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse with Marketplace does not work (glib gschemas error)
Date: Tue, 23 Aug 2016 21:08:22 +0000
Message-ID: <16521.c241879165@nixpkgs.nixlore.dev>
In-Reply-To: <16521@nixpkgs.nixlore.dev>
References: <16521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16521#issuecomment-241879165
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's a standard issue. Many apps need a wrapper to `--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:"` or the automatic `wrapGAppsHook` which does that and more.
