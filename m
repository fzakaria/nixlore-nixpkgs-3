From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Sat, 02 Dec 2017 09:10:59 +0000
Message-ID: <32212.c348679219@nixpkgs.nixlore.dev>
In-Reply-To: <32212@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#issuecomment-348679219
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seeing that ```destination = "192.168.1.2:8999-9003"; ``` (string port range) in both examples, I guess it's a bit odd to enforce the more complicated {from=a; to=b;} form for the _sourcePort_ option. I mean, either we use string in both source and dest or {int, int} in both source and dest. Mixing types in the same option feels weird. But I see that the destination option as of today uses string port.

I didn't really want to get involved in this review :-)
