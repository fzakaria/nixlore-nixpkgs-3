From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost-desktop: init at 4.1.1
Date: Sun, 20 May 2018 12:48:52 +0000
Message-ID: <40794.c390478427@nixpkgs.nixlore.dev>
In-Reply-To: <40794@nixpkgs.nixlore.dev>
References: <40794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40794#issuecomment-390478427
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the "source build" for these electron apps still needs the same fixes, because it fetches the electron binary as a node module and renames it to "mattermost-desktop", which then still has to be patched.
It also needs some extra attention, for example it pulls a binary 7z extractor, which has to be patched or worked around, removing a useless deb package creation and such.
So it is possible, a little more complexity / less maintainability but a little closer to source builds. Same would hold for signal desktop, and maybe similar packages (actually I couldn't find any package that does the node build directly).
Edit: After just trying it, npm install (which fetches all build dependencies) dosn't work in the sandbox, and all node dependencies would have to be added.
