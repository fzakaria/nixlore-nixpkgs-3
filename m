From: "bcaccia" <bcaccia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Tue, 07 Jan 2020 19:54:43 +0000
Message-ID: <74742.c571745105@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-571745105
X-GitHub-Login: bcaccia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, no luck.

My user is part of the **jackaudio**, **audio**, and **realtime** groups.

1. Cadence doesn't work. For some reason it reports that DBUS is not installed. It is as it is pulled in with the [jack2 package](https://github.com/NixOS/nixpkgs/blob/fd4ccdbe3a68478a7f442cd4ee2dfff9644ef7ee/pkgs/misc/jackaudio/default.nix#L72). I even tried explicitly installing it. Still no luck
2. I tried the script and setup for QJackCtl from [here](https://github.com/brummer10/pajackconnect). Still no Jack device is shown in Reaper or VCV Rack.
3. Tried simply running the following commands. Same result:
`pulseaudio --kill`  
`jack_control  start`

I don't use IRC normally but am able to connect to an IRC server. I previously asked the question in the #nix_os irc channel but nobody seemed to have an answer. Open to suggestions.
