From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager overwriting /etc/resolv.conf when dns set to "unbound"
Date: Tue, 21 May 2019 20:56:45 +0000
Message-ID: <61645.c494555347@nixpkgs.nixlore.dev>
In-Reply-To: <61645@nixpkgs.nixlore.dev>
References: <61645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61645#issuecomment-494555347
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that issue, but mine seems to be a little different as rebuild it doing the correct thing, and the setting in the NetworkManager.conf from the store is also correct, but it seems to be related to what @dtzWill showed as there are missing flags and dependencies from the meson build which means the installed NetworkManager can't actually properly comply with the "unbound" setting. Or at least that's my interpretation.

I think @dtzWill should fix it with the mentioned PR. Thanks for that by the way.
