From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Sat, 30 Mar 2019 23:24:43 +0000
Message-ID: <58588.c478298059@nixpkgs.nixlore.dev>
In-Reply-To: <58588@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#issuecomment-478298059
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Port 8010 must be open (streaming works by creating a temporary HTTP server on port 8010 which streams the transcoded video, then points the Chromecast to open that local URL). Any suggestions for documenting/enforcing this?

I'd drop a short comment somewhere in the vlc derivation, and add a longer `<para>` inside `nixos/doc/manual/release-notes/rl-1909.xml`, "Other Notable Changes", noting VLC gained Chromecast support, suggesting to set `networking.firewall.allowedTCPPorts = [8010]`.

Does VLC document that port somehwere obvious inside their documentation?
