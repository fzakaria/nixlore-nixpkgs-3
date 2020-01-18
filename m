From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 crashes on startup when AppArmor is enabled
Date: Sat, 18 Jan 2020 14:30:51 +0000
Message-ID: <77968.c575903417@nixpkgs.nixlore.dev>
In-Reply-To: <77968@nixpkgs.nixlore.dev>
References: <77968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77968#issuecomment-575903417
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it needs to launch through systemd service (as that's the only thing pointing to the «correct» executable) to acquire the correct permissions. The soft real time works for me when launching through GDM.
