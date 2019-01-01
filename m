From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 20:17:05 +0000
Message-ID: <53111.c450754234@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450754234
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not certain if the whole application entry was missing in the menu, or just that a question mark was displayed above the name instead of the proper icon. Could you clarify which one is the case?

No menu entry whatsoever is showing when hitting the meta key and searching both in the entire grid or by typing a few character for « Weather » or « Météo » (its name in French). No question mark icons.

> The non-localized Icon key is used as fallback so that should not be the case.

After having double checked, I noticed that there is actually also a non localized `Icon` entry in the desktop file for Gnome Photos (which is showing properly in the menu).

---

I don't know if it helps, but I successfully worked around with a desktop file put in `~/local/share/applications`. I did it with a file path (to a downloaded SVG file) as a value to `Icon`, with no localization.

~~~
Icon=/path/to/svg/file
~~~

So, the problem seems to come from a missing mapping between `Icon=org.gnome.Weather` and an actual icon.
