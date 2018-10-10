From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Wed, 10 Oct 2018 02:19:12 +0000
Message-ID: <48116.c428415142@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-428415142
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each icon theme has its cache. The difficult is that many packages may contribute with icons to the theme by installing some icons.

For instance, on my current NixOS system, the following packages (among many others) have icons installed into the `hicolor` icon theme: `hicolor-icon-theme`, `psensor`, `wpa_gui`, `caja`, etc.

As another example, the `mate` icon theme has icons installed by the packages `mate-icon-theme`, `mate-settings-daemon`, and `libmateweather`.

The `HighContrast` icon theme also has icons from different packages, like `gnome-theme-extras` and `meld`.

 When the cache is built all of its icons has to be known. How to implement this?
