From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 00:39:02 +0000
Message-ID: <22324.c276539698@nixpkgs.nixlore.dev>
In-Reply-To: <22324@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#issuecomment-276539698
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to specify parameters to the derivation in order to build different variants, but you still need to choose what the dependencies are in the default case - as mentioned, all dependencies have to be specified and the concept from other distros of "just build against whatever is on the machine" simply doesn't exist here. This is one of the (many) benefits!

Since both alsa and pulse are built for the normal KDE environment in NixOS, I suggest you add in both.
