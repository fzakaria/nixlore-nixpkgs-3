From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Sun, 15 Apr 2018 10:53:46 +0000
Message-ID: <38788.c381397143@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#issuecomment-381397143
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigate whether this dependency is really needed. `openid` is just an authentication method so it's unlikely it is a *mandatory* dependency.

> Of course not, but its usually better for everybody when it is.

Indeed, usually. Large pieces of software with many dependencies (sage and gitlab but also say chromium) require quite the dedication to make and keep it working. I would love to see these in Nixpkgs (chromium is, gitlab also but is causing trouble), but they require dedicated maintainers, and typically more than one as well. If there is a working implementation, stable over some time, then it can absolutely go in. Until then I suggest to keep it in an overlay and find collaborators for it.
