From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Fri, 23 Nov 2018 20:10:47 +0000
Message-ID: <50959.c441312148@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441312148
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sage does have `matplotlib` as a dependency, so you don't need to pull it in explicitly.

Thank you for reporting this. Relying on the user to somehow find out they have to `nix-shell -p gobjectIntrospection gtk3` is very bad UX, so I do consider this a bug. @symphorien do you know if there is an easy way to fix that in the matplotlib package without user interaction?

@fusion809 just FYI in case you planned to invest much time in it, the sage notebook is deprecated.
