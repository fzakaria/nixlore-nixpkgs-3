From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 22:20:26 +0000
Message-ID: <87661.c735467018@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735467018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People don't need to clearly know what `1` does, that's the entire point, to be able to just say "give me secure defaults", and be done, without worrying about what exactly those defaults are.

If people don't want to see a `full` setting that may break services over time, let's remove it for now. Such a PR is useful even without it.

And I already explained the problem with requiring people to add each setting manually in https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735420668.

From a quick grep through nixpkgs for `serviceConfig`, I'm estimating that around 85% of services don't use any security restrictions whatsoever, around 10% use a very small amount of restrictions, and around 5% use a lot of restrictions. Why do these 85% of services not use any restrictions? Because for one many people don't even know about them. And for another, that even if people know about them, they won't use them because it's a pain to set all of them. While we can of course try to educate people about all the settings they may set, I very much doubt this will have any noticeable impact on the problem.
