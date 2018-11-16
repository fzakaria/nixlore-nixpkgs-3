From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit ordering cycle
Date: Fri, 16 Nov 2018 02:17:15 +0000
Message-ID: <47474.c439258865@nixpkgs.nixlore.dev>
In-Reply-To: <47474@nixpkgs.nixlore.dev>
References: <47474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47474#issuecomment-439258865
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to comment that I have this same problem occurring on NixOs 19.09. 

I also have another problem which is that my tmpfs /tmp is getting mounted way too late, causing issues. I ran into this while investigating the /tmp issue. I don't yet know if they are connected or similar though. In my case, /tmp gets mounted after X starts, which causes problems down the line when applications cant find /tmp/.X11-unix or /tmp/xauth-*

@xaverdh , have you noticed a similar issue with /tmp being mounted late? Also, have you found any fix or workaround since you posted this? I am looking into fixes myself, since zram and tmpfs /tmp are features which I have incorporated into my system configuration for years and I don't want to disable.
