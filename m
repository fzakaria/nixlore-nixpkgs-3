From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop starts and just displays "Riot is misconfigured"
Date: Fri, 01 Nov 2019 21:11:16 +0000
Message-ID: <64543.c548952311@nixpkgs.nixlore.dev>
In-Reply-To: <64543@nixpkgs.nixlore.dev>
References: <64543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64543#issuecomment-548952311
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@commando-crypto Because of restrictions enforced by most web browsers, Riot web doesn't work when accessed with `file://...`. You need to either use the Electron wrapper (riot-desktop) or serve riot-web with a web server (`cd /nix/store/mw1z2jb1pckvwvwqjpdkwy60gsrwzq03-riot-web-1.5.0; python3 -m http.server 8080`).
