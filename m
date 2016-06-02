From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Thu, 02 Jun 2016 12:51:07 +0000
Message-ID: <15926.c223281665@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-223281665
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I add RPATH from `${qtbase.gtk}/lib/qt5/plugins/platformthemes/libqgtk2.so` to `LD_LIBRARY_PATH`, it works. This leaves two questions:
1. Why would `libQtWidgets`, not `libqgtk2.so` plugin, try to load GTK theme?
2. How does one use this plugin, so that it works for both 5.5 and 5.6?
