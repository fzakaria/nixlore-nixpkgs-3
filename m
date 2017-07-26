From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Wed, 26 Jul 2017 12:24:22 +0000
Message-ID: <27609.c318037484@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-318037484
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're going the C++ rewrite route, we should rewrite the entire ld-wrapper in C++ (and incorporate expand-response-params), rather than have a shell script calling out into some disparate C++ programs.

Makes sense; I haven't looked into what the non-stat()-related parts do in detail yet, so that's probably for another day; in the meanwhile I've put the C++ code into this [gist](https://gist.github.com/nh2/fd4dfc126db93da9d6f3e3566b27b824).
