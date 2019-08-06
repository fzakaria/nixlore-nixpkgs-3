From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplusToolbox: 1.5.7 -> 1.6.0
Date: Tue, 06 Aug 2019 23:12:02 +0000
Message-ID: <65948.c518877022@nixpkgs.nixlore.dev>
In-Reply-To: <65948@nixpkgs.nixlore.dev>
References: <65948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65948#issuecomment-518877022
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's preferable to use a bundled jre if at all avoidable. It makes it more difficult to override its behaviour etc. with regular nix approaches

Yeah I agree.

> Has it become more difficult to use our own?

Yep. The toolbox binary now looks for the packaged jre directly instead of whatever java is in PATH.


I suppose we could try to override the lookup to get the old behavior back but I haven't tried that yet.
