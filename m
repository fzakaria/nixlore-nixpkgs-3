From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 18 Jan 2019 11:44:27 +0000
Message-ID: <54150.c455519629@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-455519629
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially, I was thinking about having options like `programs.dconf.dbs.<name>.org.gnome.desktop.background.picture-uri` but that would make `string + attrset` ambiguous. `<name>.<schema>.<key>` would probably be better, albeit the presence of periods would mean having to quote the schema id: `<name>."org.gnome.desktop.background".picture-uri`.

Personally, I like your second example (with the possibility of using the value directly when not locking) better, since I do not need many locks and think that having them next to the key they are locking would be most clear. But I can imagine someone wanting to lock everything, which would not be very comfortable this way.

Also note that GSettings values are typed so we might need to serialize arbitrary [GVariants](https://developer.gnome.org/glib/stable/glib-GVariantType.html#glib-GVariantType.description).

> Not sure if there's much point in supporting more than one setting file per db?

Perhaps if they came from a different source (network drive). I would not bother with that.

What we probably do want is the ability to specify name of the `user-db`. And maybe setting some extra `file-db` for special profiles like `gdm`.
