From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Mon, 09 Mar 2015 22:58:25 +0000
Message-ID: <5409.c77962775@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-77962775
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default config for cups-browsed should be fine (there is really nothing to configure, it just discovers printers and adds them).

Check that `cups-browsed.service` is started. Check whether `avahi-browse -a` sees your printer. If it does, show us the output of `avahi-browse _ipp._tcp -r`.

I have no idea where does this `cups.service` come from. AFAIK the cups service is called `cups.service` on most distros but on NixOS it is called `cupsd.service` and there are no traces of `cups.service` in the NixOS sources. Maybe seeing `systemctl show cups.service` could help.
