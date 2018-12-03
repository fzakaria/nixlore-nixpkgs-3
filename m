From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Mon, 03 Dec 2018 13:23:49 +0000
Message-ID: <51344.c443708373@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-443708373
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, matplotlib can be used for non-interactive plotting. But I think at least as much if not more of the use cases are interactive. With the current situation, this can be very confusing for users who expect `plot.show()` to actually show something. Even when installing `tkinter` it will not work by default, one has to explicitly enable it as a backend. When matplotlib is built with tkinter however, it will be selected by default.

Most of the closure size increase should not be unique to matplotlib for most users. I think it is very much worth it.
