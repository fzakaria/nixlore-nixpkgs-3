From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 17:31:32 +0000
Message-ID: <36881.c372751095@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372751095
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be clear -- when application uses `libpulse` (or > `libpulse-simple`) and tries to open a connection to it with some default settings, would those libraries try to launch PulseAudio? 

I just answered most of that in my previous comment. To repeat, `libpulseaudio-vanilla` does it best to start PA daemon, but unless you had it in PATH already or you had the service already, it fails. This PR doesn't change much in that regard (because of the `libsOnly` thing on `master`), but if you did have PA in PATH, but didn't notice it, this PR does harden your config.

I agree, that on current NixOS `libpulseaudio-vanilla` under common config this PR doesn't do much hardening under normal circumstances (it has other benefits, though). My problem is that PA is so complex it's too easy to screw it up. I mean, Firefox, of all the proponents of PA, fail to use the library correctly (https://bugzilla.mozilla.org/show_bug.cgi?id=1444519). What do you expect from mere mortals?

>> libglvnd
>> libpulsevnd

Ok.
