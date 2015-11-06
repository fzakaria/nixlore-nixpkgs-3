From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtCreator crashes if running in an environment with different Qt version
Date: Fri, 06 Nov 2015 21:57:12 +0000
Message-ID: <10847.c154554178@nixpkgs.nixlore.dev>
In-Reply-To: <10847@nixpkgs.nixlore.dev>
References: <10847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10847#issuecomment-154554178
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But when I update the Qt toolkit from the default 5.4, which is the same version as QtCreator is built with, to 5.5

I'm unclear what's happening here, but I think you're using Qt Creator (built with Qt 5.4) in an environment where Qt 5.5 is installed, is that right? Yes, that should be possible. However, Qt Creator is picking up its plugins from the environment because it is not purely wrapped. The Qt 5.5 packages come with a mechanism to wrap Qt programs purely so this doesn't happen; I would recommend building Qt Creator with Qt 5.5.
