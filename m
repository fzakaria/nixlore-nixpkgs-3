From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: override systemd unit file execstart for bluetooth
Date: Mon, 16 Sep 2019 16:41:02 +0000
Message-ID: <63703.c531858516@nixpkgs.nixlore.dev>
In-Reply-To: <63703@nixpkgs.nixlore.dev>
References: <63703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63703#issuecomment-531858516
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>   This sadly doesn't work for me, I keep running into either already define
>   or infinite recursion errors as explained here:
>   https://stackoverflow.com/questions/50678639/how-to-change-the-serviceconfig-of-a-service-defined-in-nixpkgs-from-configurati
>
>   There's also this PR that fixes this: #41446 but I'm stuck whilst waiting
>   for this to be released..

bluetooth is not a user service - it's a system service, so any kind of overrides should happen on ```systemd.services.bluetooth``` and not ```systemd.user.services.bluetooth```.
