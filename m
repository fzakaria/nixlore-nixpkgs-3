From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: gobject-introspection: Support cross
Date: Thu, 21 May 2020 04:46:24 +0000
Message-ID: <88222.c631876927@nixpkgs.nixlore.dev>
In-Reply-To: <88222@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222#issuecomment-631876927
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The exe wrapper is sadly mandatory for anything generating typelibs (compiled gir files), but anything purely consuming them at runtime doesn't need the exe wrapper: it just links girepository like any other C library.

Well I would be kind of surprised if you needed the emulator at runtime - it would be the cross compiled architecture :)

Meson could just provide exe_wrapper everywhere for consistency. qemu-user at least has few dependencies.
