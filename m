From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 20:26:00 +0000
Message-ID: <26094.c304114541@nixpkgs.nixlore.dev>
In-Reply-To: <26094@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#issuecomment-304114541
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason that this couldn't be graphical-session.target?

I wanted to use a different target name because we would have to override some options and the semantics of the unit would slightly change. My guess is that no package is currently shipping systemd units with `graphical-session.target` anyways because no distro I checked (Debian, Fedora) adopted this but please prove me wrong. :)

> It would be also cool, if we can make graphical-session.target a recommendation/standard in systemd. That way also upstream project would begin to use the target in their units. This might be worth a discussion in upstream.

Here is a talk about `graphical-session.target` from systemd.conf and about some of the problems and hacks needed with this approach: https://www.youtube.com/watch?v=hq18daxTkLA
