From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Thu, 02 Jun 2016 13:06:58 +0000
Message-ID: <15926.c223285496@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-223285496
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would libQtWidgets, not libqgtk2.so plugin, try to load GTK theme?

That's just the how Qt upstream chose to structure the plugin. I don't know what their rationale is, but from reading the source I can tell you that is where the references to `libgtk-x11` should be.

> How does one use this plugin, so that it works for both 5.5 and 5.6?

It should be enough to install it to a profile (system or user). The plugin should be backwards-compatible, so installing `qt56.qtbase.gtk` will work with Qt 5.6 or Qt 5.5.
