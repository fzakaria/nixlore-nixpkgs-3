From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Fri, 28 Jun 2019 13:06:33 +0000
Message-ID: <63821.rc298585958@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc298174568@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc298174568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r298585958
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -515,7 +515,7 @@
>        sddm = 175;
>        tss = 176;
>        #memcached = 177; # unused, removed 2018-01-03
> -      #ntp = 179; # unused
> +      ntp = 179;

You are right about current usage... I am really getting burned by the letter `s` this MR. I did the grep for `DynamicUsers`. However my other points stand.

These files are not temporary, for ntpd this is namely the drift file is used.
>The drift file is used to store the frequency offset between the system clock running at its nominal frequency and the frequency required to remain in synchronization with UTC. If present, the value contained in the drift file is read at system start and used to correct the clock source. Use of the drift file reduces the time required to achieve a stable and accurate time. The value is calculated, and the drift file replaced, once per hour by ntpd. The drift file is replaced, rather than just updated, and for this reason the drift file must be in a directory for which ntpd has write permissions. 

For ntpsec there are can be several stats files that are meant to be read by other programs.

But beyond that, this is a large change to an existing core NTP module. If we want to go down the route to moving to DynamicUser then it should be in it's own CR, not complicate this one.
