From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncplay: 1.6.4 -> 1.6.4a, and upgrade dependency from Qt4 to Qt5
Date: Thu, 19 Dec 2019 21:05:05 +0000
Message-ID: <63882.c567676477@nixpkgs.nixlore.dev>
In-Reply-To: <63882@nixpkgs.nixlore.dev>
References: <63882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63882#issuecomment-567676477
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""` error inside a `nix-shell --pure` and I have pushed a fix using `wrapQtAppsHook` that fixes it.
