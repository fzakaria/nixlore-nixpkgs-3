From: "lucsoft" <lucsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottle Bug again: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Mon, 28 Dec 2026 12:13:50 +0000
Message-ID: <551802.c8149856955@nixpkgs.nixlore.dev>
In-Reply-To: <551802@nixpkgs.nixlore.dev>
References: <551802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551802#issuecomment-8149856955
X-GitHub-Login: lucsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I have the same problem, but with a different game (Industry Giant 2, no MP3 music). My workaround is simply to set `GST_PLUGIN_SYSTEM_PATH_1_0=/usr/lib/gstreamer-1.0:/usr/lib32/gstreamer-1.0`, then it works. The problem seems to be that Bottles limits the system environment and therefore doesn't find it, and we would need to patch Bottles for this, to add it to the list by default.

Original (German)
Sieht so aus als hätte ich das gleiche Problem aber ein anderes Game (Industry Giant 2, keine MP3 Musik) mein Workaround ist hier einfach `GST_PLUGIN_SYSTEM_PATH_1_0=/usr/lib/gstreamer-1.0:/usr/lib32/gstreamer-1.0` gesetztdan ngeht es. Problem anscheind das Bottles System Enviroments Limitiert und das daher nicht findet und wir bottles hierfür patchen um es per default zu adden in der liste

*Machine-translated with Claude Code, which also helped with debugging.*
