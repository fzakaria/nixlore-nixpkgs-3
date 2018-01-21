From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: libQt5Qml segfault at startup
Date: Sun, 21 Jan 2018 00:32:12 +0000
Message-ID: <32577.c359213644@nixpkgs.nixlore.dev>
In-Reply-To: <32577@nixpkgs.nixlore.dev>
References: <32577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32577#issuecomment-359213644
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've encountered the same issue. Though I did not save any log output.

1. login to plasma 5 session
2. see KDE loading screen
3. blank screen (only background color). Mouse visible. No other output.

Removing the .cache files and logging in again did restore functionality.

Interestingly, prior to this I was using Plasma 5 on a much smaller screen (1024x768) on integrated graphics while I configured a discrete GPU. Perhaps either the change in GPU or resolution is not handled by QML appropriately?
