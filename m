From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Mon, 13 Jan 2020 16:30:59 +0000
Message-ID: <71283.c573750912@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-573750912
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffreyBenjaminBrown Some commensts on your audio.nix:
Did you just copy the soundcardPciId or did you run the command to find it?
I have bad experiences with jackdbus; I just start it manually.
So maybe try disabling the service and configuring/starting it with qjackctl.
Speaking of which: you don't need the packageOverrides unless you want to run 2 qjackctl instances on the same x-server.  Unlikely.

Note: the only suggestion I made that actually might help with your problem is to start jack via qjackctl. 
Lemme know how it goes.
Get your jackd settings (to be set in the qjackctl GUI) from elsewhere, for example the Arch Pro Audio wiki page.

Lemme know how it goes!
