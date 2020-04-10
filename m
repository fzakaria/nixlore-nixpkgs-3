From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openarena: add community map pack
Date: Fri, 10 Apr 2020 00:42:47 +0000
Message-ID: <84868.c611819469@nixpkgs.nixlore.dev>
In-Reply-To: <84868@nixpkgs.nixlore.dev>
References: <84868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84868#issuecomment-611819469
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ideally users of this package could choose whether they want the community maps.

The map pack needs to go into openarena's `baseoa` directory.

What's a good pattern to support optionality here?

Should the map pack be a separate derivation, and then copied into the openarena derivation? I think that'd make the openarena derivation large, and thus lose nix cache benefits. I couldn't find a way to configure openarena to look at multiple directories for game resources.
