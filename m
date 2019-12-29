From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nat - can't access services on the NAT box host
Date: Sun, 29 Dec 2019 11:26:49 +0000
Message-ID: <76115.c569496570@nixpkgs.nixlore.dev>
In-Reply-To: <76115@nixpkgs.nixlore.dev>
References: <76115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76115#issuecomment-569496570
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it simply came down to updating networking.firewall.allowedTCPPorts to allow access to home-assistant's port (or in my example, the python server port). Ouch. (edit: to be clear, the ouch is directed inward, this is my own mistake that I've made before and keep forgetting).

I know the discussion about default opening ports has been had but it'd be cool to have a linter/warning system/tool that could tell users about potential misconfigurations. (If the user wanted to only run it locally, they could hint/declare this somehow, via some mechanism I'm handwaving into existence).
