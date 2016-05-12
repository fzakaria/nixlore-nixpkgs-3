From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission service broke after 15.09 -> 16.03 upgrade
Date: Thu, 12 May 2016 08:53:29 +0000
Message-ID: <15361.c218697928@nixpkgs.nixlore.dev>
In-Reply-To: <15361@nixpkgs.nixlore.dev>
References: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361#issuecomment-218697928
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the issue.

Here is what I did. I took a NixOS 15.09 machine (latest commit, 91371c2bb6e20fc0df7a812332d99c38b21a2bda), copied your config and activated. Transmission works (webUI is up), as expected. Then I switched to release-16.03 branch (latest commit, d3456dc1e490289094684f97648c6180ee1cc0f0), and ran `sudo nixos-rebuild switch -I nixpkgs=.`. Transmission webUI was still up. Rebooted the machine, so no previous (runtime) state could interfere. Transmission webUI is still up. Added a .torrent in the webUI and watched it get downloaded.

Note that I get "Could not connect to tracker" message on both NixOS 15.09 and 16.03, although in 16.03 the message is prefixed with "Scrape error:". But transmission still works, the webUI is up and I can see it downloads files.
