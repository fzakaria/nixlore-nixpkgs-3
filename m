From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixing incompatible Qt library (version 0x50902) with this library (version 0x50901)
Date: Thu, 02 Nov 2017 05:52:15 +0000
Message-ID: <30551.c341324556@nixpkgs.nixlore.dev>
In-Reply-To: <30551@nixpkgs.nixlore.dev>
References: <30551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-341324556
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, not for Qt programs. Qt loads plugins at runtime for most features. We let it search your environment for plugins so that you can do things like use themes and run Qt applications outside KDE. Unfortunately, Qt freaks out if it even sees an old plugin, so if you have anything old hanging around it will cause problems. This problem can be circumvented by installing something in the user profile because that profile will be searched first (so if Qt finds the plugin it needs in the user environment, it never runs into the bad plugin in the global environment).

I found that if I have an environment based on a different hash such as 8fefa85f5cc95a99c78776fdfb971deff3592cab and I install a qt package into my nix-env from a nixpkgs repository at a newer hash such as e4913c2d303cb58cc8d31abf0854d3b332fa62de, this error occurs too. So it seems you need to have compatible "environments" as well. This happened in https://github.com/NixOS/nixpkgs/pull/27790
