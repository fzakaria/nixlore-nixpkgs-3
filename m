From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix coturn to also come properly up if dhcpcd is used.
Date: Sat, 16 Sep 2017 05:38:32 +0000
Message-ID: <29415.c329947465@nixpkgs.nixlore.dev>
In-Reply-To: <29415@nixpkgs.nixlore.dev>
References: <29415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29415#issuecomment-329947465
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `network-online.target` would need to be in `Wants` as well as `After`. It's also interesting to note that [the systemd docs](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/) seem to advise against this type of dependency.

Is there a reason not to just listen on the wildcard addresses? With a truly dynamic IP, I'm not sure how usefully you could do anything else.
