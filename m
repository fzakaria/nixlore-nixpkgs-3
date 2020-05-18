From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault (core dumped)
Date: Mon, 18 May 2020 08:43:59 +0000
Message-ID: <77460.c630036684@nixpkgs.nixlore.dev>
In-Reply-To: <77460@nixpkgs.nixlore.dev>
References: <77460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77460#issuecomment-630036684
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an upstream issue about using wayland and VirtualBox: https://www.virtualbox.org/ticket/18679

Wayland is currently not supported in VirtualBox as they have some x11 specific code which needs to be removed first.

The Qt xcb plugin seems to be the only supported variant, so we could add `QT_QPA_PLATFORM=xcb` to the wrapper until is wayland supported.
