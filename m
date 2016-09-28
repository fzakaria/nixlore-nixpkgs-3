From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Wed, 28 Sep 2016 16:12:58 +0000
Message-ID: <19029.c250216237@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250216237
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy just a guess, but `partOf = [ "sys-subsystem-net-devices-%i.device" ];` should take care of restarting the supplicant..

By the way: I thought `wpa_supplicant` by @globin is the _new_ module.. I really don't understand why we have both...
The `wpa_supplicant` module uses a udev rule and a `resumeCommand` to restart..

Anyhow: Both look broken to me since they have `wantedBy = [ "network.target" ]` when they really should have `wants = [ "network.target" ]` and _maybe_ `wantedBy = [ "multi-user.target" ];`.
