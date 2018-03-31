From: "Limero" <Limero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: RuneScape NXT Client (runescape-launcher)
Date: Sat, 31 Mar 2018 14:49:13 +0000
Message-ID: <30582.c377698177@nixpkgs.nixlore.dev>
In-Reply-To: <30582@nixpkgs.nixlore.dev>
References: <30582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30582#issuecomment-377698177
X-GitHub-Login: Limero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess nixpkgs-update has to be modified for this to work. The simplest way I can figure out how to look for updates would be to occasionally grab the content-length of the .deb and treat that as a version number, if it's different, download the .deb, get sha256 and update package. Actual version updates happens so rarely that they can be done manually, last 2.2.4 update was released 03 Apr 2017.

Grabbing content-length with curl:
`curl -I https://content.runescape.com/downloads/ubuntu/pool/non-free/r/runescape-launcher/runescape-launcher_2.2.4_amd64.deb`
