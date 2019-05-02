From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome 4.3: beautiful.gtk is not supported
Date: Thu, 02 May 2019 20:44:21 +0000
Message-ID: <60538.c488825692@nixpkgs.nixlore.dev>
In-Reply-To: <60538@nixpkgs.nixlore.dev>
References: <60538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60538#issuecomment-488825692
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for our suggestions. Here are my thoughts:

1. using `gtk3` seems to work as well, the closure size is 222.9M instead of 223.4M
2. `wrapGAppsHook` seems quite conveniet, but awesome needs additional `--search` options in the wrapper and it's unclear to me whether we could do that after introducint `wrapGAppsHook`
3. `wrapGAppsHook` uses `wrapProgram` that seems to have negative effects, see #60229 so we may have to look for alternative solutions anyway (Awesome does not seem to use much of GTK anyway as it's not a GTK app)
