From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 21:36:22 +0000
Message-ID: <60176.c486436566@nixpkgs.nixlore.dev>
In-Reply-To: <60176@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#issuecomment-486436566
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into if onboard should depend on mousetweaks. First I was confused that it depends on the old settings schemas `org.gnome.Mousetweaks` but apparently, it is only used for determining whether mousekeys are installed:
https://bazaar.launchpad.net/~onboard/onboard/trunk/view/head:/Onboard/ClickSimulator.py?start_revid=2295#L443

I suggest adding it to `buildInputs` of `onboard`.

And we might want to patch https://bazaar.launchpad.net/~onboard/onboard/trunk/view/head:/Onboard/ClickSimulator.py?start_revid=2295#L482
