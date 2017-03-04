From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Sat, 04 Mar 2017 09:17:57 +0000
Message-ID: <23474.c284139289@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-284139289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is surprising to me.  Apparently qtbase can decide to use `lib/qt5/plugins/platformthemes/libqgtk3.so` and thus show gtk3 file dialogs.  Those lead to a crash unless the executable can find the schemas; we typically solve this by a wrapper that extends `$XDG_DATA_DIRS` by `${gtk3.out}/share/gsettings-schemas`. (IIRC `wrapGAppsHook` does this automatically, maybe conditioned on having `gtk3` in build inputs.)

I suspect all Qt apps may suffer from this problem. /cc @ttuegel.
