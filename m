From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Tue, 07 Feb 2017 20:00:35 +0000
Message-ID: <22498.c278122371@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-278122371
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, seems that we do the wrong thing :D I'm not sure how to do better though; in this particular case I'd set `systemd.services.foo.environment.PYTHONPATH` but that's non-ideal too...

EDIT: The wrong thing -- mixing hooks for building and running.
