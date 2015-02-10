From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cdemu packages and module
Date: Tue, 10 Feb 2015 12:19:30 +0000
Message-ID: <6278.c73690455@nixpkgs.nixlore.dev>
In-Reply-To: <6278@nixpkgs.nixlore.dev>
References: <6278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6278#issuecomment-73690455
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. One issue remains: The file chooser doesn't display the trash icon and there is a warning `Gtk-WARNING **: Could not find the icon 'user-trash-full-symbolic'. The 'hicolor' theme
was not found either, perhaps you need to install it.`

If I add the hicolor theme to buildInputs, the warning goes away, but the trash icon still isn't displayed properly. I wouldn't like to depend on a gnome-icon theme, because this is not a gnome app. Any idea?

Out of curiosity: Why do I need to add glib to buildInputs, when it's in propagatedBuildInputs of gtk3?
