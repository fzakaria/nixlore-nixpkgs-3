From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No DNS until restarting firefox
Date: Mon, 18 May 2020 08:55:04 +0000
Message-ID: <87221.c630043006@nixpkgs.nixlore.dev>
In-Reply-To: <87221@nixpkgs.nixlore.dev>
References: <87221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87221#issuecomment-630043006
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My gut feeling is that it has something to do with `nscd`

I'd tell you to make a `systemd-analyze graph` plot to debug this; but nscd restarts like 3 times (For reasons i do not understand) during bootup which causes it not to get rendered in that graph :(
