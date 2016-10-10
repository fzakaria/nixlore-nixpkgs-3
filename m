From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11 module: don't restart the display manager indefinitely
Date: Mon, 10 Oct 2016 20:35:29 +0000
Message-ID: <19418.c252738788@nixpkgs.nixlore.dev>
In-Reply-To: <19418@nixpkgs.nixlore.dev>
References: <19418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19418#issuecomment-252738788
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixed the timeouts because X11 takes longer to start than expected. I tested by using the `auto` diplay-manager and adding `exit 1` at the top of my `.xsession` file, works great!
