From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Wed, 31 May 2017 21:17:39 +0000
Message-ID: <20271.r41357935@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#pullrequestreview-41357935
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These changes looks good and succeeded where I failed to improve the module system in the past.  This solve the uniqueness issue of the display manager, while providing a simple and nice interface for it.

On the other hand, the change to the `auto` display manager highlights one of the pitfall introduced by the uniqueness, which is that we would either have to repeat the config, or find another way to carry the result than the option which got used for the input. (see comments below)
