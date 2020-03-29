From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With ibus enabled, some programs take 25 seconds to start, waiting on dbus
Date: Sun, 29 Mar 2020 00:55:50 +0000
Message-ID: <75120.c605540532@nixpkgs.nixlore.dev>
In-Reply-To: <75120@nixpkgs.nixlore.dev>
References: <75120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75120#issuecomment-605540532
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From above it looks like Xfce.

I would not be surprised if this was Nixpkgs bug – `GFile` and its GVfs backend are very dynamic and there are still many unfixed bugs with forgetting to set `GIO_EXTRA_MODULES`.

Adding a portal would not help since it is `GFile` blocking, and `IBUS_USE_PORTAL` just switches to a different branch.
