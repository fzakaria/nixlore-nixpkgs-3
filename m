From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add security.firejail
Date: Sun, 24 Aug 2014 10:00:07 +0000
Message-ID: <3692.c53186409@nixpkgs.nixlore.dev>
In-Reply-To: <3692@nixpkgs.nixlore.dev>
References: <3692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3692#issuecomment-53186409
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this might just as well be done "manually" (or very close to it). I have a similar situation with dumpcap (from wireshark) where I have used "security.setuidOwners = { ... }" in my configuration.nix. There I also specify that only a certain group of users get access, which is something I think is a nice feature. Of course, that could be added to this PR too, but then you're even closer to the same user configuration effort of doing it "manually".

So I think this will get a -1 from me, because using setuidPrograms or setuidOwners directly is (almost) equally easy and more flexible.
