From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome_mplayer fails with format string build warning
Date: Mon, 20 Mar 2017 14:00:13 +0000
Message-ID: <24096.c287767144@nixpkgs.nixlore.dev>
In-Reply-To: <24096@nixpkgs.nixlore.dev>
References: <24096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24096#issuecomment-287767144
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be eventually fixed by a proper patch, but most occurrences are completely harmless and don't necessarily mean it is a security issue. Also that is the only hardening option that does not give us further runtime guarantees for security so it is mostly harmless to turn it off if it is still more preferable to make the build succeed at all.

But definitely feel free to grep for `hardeningDisable.*format` and write patches, especially for upstream, I'd appreciate this a lot but I myself sadly don't have the time.

Edit: pushed to `release-16.09`, too.
