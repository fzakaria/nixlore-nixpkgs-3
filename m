From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 19:50:44 +0000
Message-ID: <39400.c384057818@nixpkgs.nixlore.dev>
In-Reply-To: <39400@nixpkgs.nixlore.dev>
References: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400#issuecomment-384057818
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I do `waitForWindow` before `xdotool`, the window is already there. But maybe the WM hasn't decorated and set all of the window's properties yet. I could wrap the `xdotool` call in a `waitUntilSucceeds()` loop.  Or use `windowfocus` alternative to `windowactivate`.
