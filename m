From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome shell 3.36.1
Date: Fri, 10 Apr 2020 18:05:03 +0000
Message-ID: <84792.c612148978@nixpkgs.nixlore.dev>
In-Reply-To: <84792@nixpkgs.nixlore.dev>
References: <84792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84792#issuecomment-612148978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so `org.gnome.Shell.Extensions` is a portal-like service in `$out/share/gnome-shell/org.gnome.Shell.Extensions` (https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/master/js/dbusServices/extensions/main.js) and `org.gnome.Extensions` is the app. The error was coming from the service but you were inserting the typelibs to the app, which failed because it depends on the service.
