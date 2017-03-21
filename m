From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 20:12:26 +0000
Message-ID: <24133.c288203568@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288203568
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The old kdeWrapper would set up propagatedUserEnvPkgs automatically. Now it uses buildEnv, which doesn't do that, so we need to go back and set up propagatedUserEnvPkgs manually for every KDE package.

Let me retract this statement: there is no problem here. We did have this bug at one time, but it was fixed in a non-obvious way by propagating everything to the environment.
