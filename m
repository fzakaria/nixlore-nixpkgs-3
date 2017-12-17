From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use GTK3 by default where applicable
Date: Sun, 17 Dec 2017 05:07:54 +0000
Message-ID: <18559.c352232675@nixpkgs.nixlore.dev>
In-Reply-To: <18559@nixpkgs.nixlore.dev>
References: <18559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18559#issuecomment-352232675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #32749, I removed `libcanberra_gtk2` from `gnome3.gsound`, `gnome3.gnome_control_center`, `gnome3.mutter` and `gnome3.pomodoro`. Though some of them still have gtk2 transitively from other derivations (`ibus`, `gnome3.caribou`).

Maybe it would be possible to move the gtk modules (`$out/lib/gtk-{2,3}.0`) into a separate outputs whitelisted through NixOS module (e.g. `i18n.inputMethod.ibus.toolkits = [ "gtk2" "gtk3" "qt5" ]`). Or perhaps blacklisting makes more sense here. `libcanberra` would be more complicated since there are also [libraries](https://user-images.githubusercontent.com/705123/34076716-c45b982c-e2ef-11e7-9e62-1f2f17daabab.png). And `gnome3.caribou` is troubling as well since GNOME Shell will presumably crash when trying to use touch screen in the absence of some of caribou’s component (gtk module? need to investigate).
