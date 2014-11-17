From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-agent: Limit the amount of time it keeps a key
Date: Mon, 17 Nov 2014 08:08:07 +0000
Message-ID: <4981.c63271335@nixpkgs.nixlore.dev>
In-Reply-To: <4981@nixpkgs.nixlore.dev>
References: <4981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4981#issuecomment-63271335
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as "security" is concerned, we are dealing in probabilities here. By loading your SSH key into an agent, you're betting that an attacker cannot get (privileged) access to your machine. The timeout feature changes that bet to saying that an attacker cannot get access to your machine _within a certain amount of time_. IMHO, that is a quantitative improvement, but not a qualitative one. 

In some cases, it's useful to have keys expire, I guess, but I don't see any advantage for me personally. If I'd be bothered by the possibility of someone else getting control over my machine, then I wouldn't store or use personal SSH keys an that computer in the first place.
