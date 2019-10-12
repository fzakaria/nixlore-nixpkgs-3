From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-session: always run /etc/set-environment on startup
Date: Sat, 12 Oct 2019 18:53:46 +0000
Message-ID: <70501.c541352110@nixpkgs.nixlore.dev>
In-Reply-To: <70501@nixpkgs.nixlore.dev>
References: <70501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70501#issuecomment-541352110
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the failure I saw was with a436602, but without https://github.com/NixOS/nixpkgs/pull/70430. I'm fairly certain that the wrapperDir fix actually resolves the issue, just strange that a436602 doesn't work by itself. Perhaps the pam environment somehow takes precedent (though that wouldn't explain why eg. the first login works) :confused: 

I guess with a436602 we can at least be more confident that users will get stuff they've set using `environment.variables`. gnome-session probably won't clobber random variables, hopefully :laughing:
