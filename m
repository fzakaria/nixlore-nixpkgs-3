From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 2.9.4 -> 3.0
Date: Sun, 17 Dec 2017 14:27:53 +0000
Message-ID: <32642.c352259450@nixpkgs.nixlore.dev>
In-Reply-To: <32642@nixpkgs.nixlore.dev>
References: <32642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32642#issuecomment-352259450
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still a little unclear why it is that there were no problems of this kind with qt4? Simply a change in architecture between qt4 and 5?

Qt 4 didn't use plugins this way while Qt 5 makes extensive use of plugins. We also only ever shipped one version of Qt 4 at a time, but we ship multiple Qt 5 versions; we must be very careful about plugin compatibility. We could (and once did) use wrappers to take care of this; then programs work the way developers expect, but not the way that users expect. So this was my compromise between developer and user experience. I don't like it, but I don't know how to do better right now. ☹️
