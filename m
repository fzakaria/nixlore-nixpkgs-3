From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: enable smartcard support
Date: Fri, 12 Oct 2018 20:09:25 +0000
Message-ID: <48282.c429448161@nixpkgs.nixlore.dev>
In-Reply-To: <48282@nixpkgs.nixlore.dev>
References: <48282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48282#issuecomment-429448161
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are docs:
- https://gitlab.freedesktop.org/spice/libcacard/blob/master/docs/libcacard.txt
- https://www.spice-space.org/smartcard-usage.html
- https://wiki.qemu.org/Features/Smartcard

This seems to be able to store keys on the host (instead of smartcard) while only exposing virtual smartcard interface to the guest, thus not leaking any secrets to it.

Also, I imagine this will work with both guest and host using the same physical smartcard at the same time, unlike USB redirection.

But then, primary reason I'm sending this pull request is because GNOME Boxes expects smartcard support.
