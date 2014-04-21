From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document changes since the 13.10 release
Date: Mon, 21 Apr 2014 21:05:54 +0000
Message-ID: <2112.c40977240@nixpkgs.nixlore.dev>
In-Reply-To: <2112@nixpkgs.nixlore.dev>
References: <2112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2112#issuecomment-40977240
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For dev docs:
New $XDG_ICON_DIRS and $GSETTINGS_SCHEMAS_PATH env variables.
$XDG_ICON_DIRS is filled by gnome-icon-theme with all the /share directories that have a /share/icons.
$GSETTINGS_SCHEMAS_PATH is filled by glib with all the /share/gsettings-schemas/$package including the derivation being built itself. It must be used by all the gtk3 apps, and any glib app that use gsettings.
Note that gnome3 is composed of a core, and apps. Currently core is about to be complete, while only few apps are packaged.
