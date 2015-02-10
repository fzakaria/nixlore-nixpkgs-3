From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd: directory /var/lib/mpd cannot be created due to permission errors
Date: Tue, 10 Feb 2015 04:11:48 +0000
Message-ID: <6277.c73641513@nixpkgs.nixlore.dev>
In-Reply-To: <6277@nixpkgs.nixlore.dev>
References: <6277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6277#issuecomment-73641513
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a guess, but the problem might be that mpd's preStart script is executed as the mpd user. Enable PermissionsStartOnly in the mpd service configuration to execute preStart as root instead.
