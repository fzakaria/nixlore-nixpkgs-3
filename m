From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 15:16:28 +0000
Message-ID: <24133.c288111528@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288111528
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notice that okular is not wrapped by makeQtWrapper, rather by kdeWrapper which has different code (I wanted to unify them but let's skip this for minimal patch).

Agreed. I am trying to remove `makeQtWrapper` so we should revisit that issue later.

That wrapper, though. That is all kinds of messed up. ☹️

1. The Qt paths are not set correctly.
2. `$0` is not quoted correctly.
3. `extraFlagsArray` is not initialized.

Something is seriously wrong with `kdeWrapper`. That's a separate issue; I think we need to put off fixing that for the moment.
