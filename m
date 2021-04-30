From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Fri, 30 Apr 2021 10:11:00 +0000
Message-ID: <86257.c829991434@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-829991434
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer https://github.com/ValveSoftware/steam-for-linux/issues/7686 seems potentially related— if this is true, setting env vars like we are currently won't help for subprocesses at all, as they only affect Steam itself. :(

I assume this is done to avoid user-set environment variables from causing havoc with games (e.g. libraries needed to run Steam may not be what you want to load into a specific game, if it requires a specific version of SDL, etc). I'm not sure how to go about solving this, as it may require changes to Steam as well.
