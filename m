From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wrapPython: fix for paths with spaces
Date: Sat, 04 Mar 2017 14:23:22 +0000
Message-ID: <22962.c284154410@nixpkgs.nixlore.dev>
In-Reply-To: <22962@nixpkgs.nixlore.dev>
References: <22962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22962#issuecomment-284154410
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's because we don't quote paths in `makeWrapper`, which previously was hidden by a bug there. I'll try a change but this is a mass rebuild and it'll be a long time till I can confirm if that fixes Blink.
