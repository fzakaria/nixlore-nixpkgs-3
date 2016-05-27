From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Fri, 27 May 2016 17:05:13 +0000
Message-ID: <15046.c222200624@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-222200624
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what about avoid touching pkgconfig and removing pcre from glib private require? It's clearly put by glib devs here https://github.com/GNOME/glib/blob/master/glib-2.0.pc.in but there's no need in nix because glib links directly to libpcre, and libpcre headers are not exposed.
