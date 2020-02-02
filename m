From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS over TLS wiki setup not working
Date: Sun, 02 Feb 2020 23:14:08 +0000
Message-ID: <79102.c581188538@nixpkgs.nixlore.dev>
In-Reply-To: <79102@nixpkgs.nixlore.dev>
References: <79102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79102#issuecomment-581188538
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, nslookup _works on my machine_ ;). Does the output of your nslookup state that `127.0.0.1#53` is being used? If yes, maybe the default DNS servers are blocked in that region aswell. Alternatively, traffic could be blocked on port 853.

You can try to solve these problems by adding more DNS servers, that have other ports enables (examples are given on the wiki page), though that is the long way around. A packet capture would make identifying these issue much easier.

(I assume you have already considered that an SSH-, Shadowsocks-, or Tor proxy are overkill for that region, stay safe)

EDIT: Nice to hear @rht . I personally dislike some of cloudflare's practices, so I would not recommend them. A troubleshooting section with "Can't access any websites? Try using other DNS provides" seems good to me.

EDIT2: Remember to close the issue.
