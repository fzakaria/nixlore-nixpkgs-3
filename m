From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Wed, 26 Feb 2020 21:46:23 +0000
Message-ID: <75867.c591660756@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-591660756
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we could add different priorities to the gnome/plasma mkDefault, but that's pretty hacky. Ideally we'd have a better way to do per desktop config. That's doable by pushing things into shellInit and matching on `XDG_DESKTOP_SESSION`. That's hardly super pretty either, but it would solve the problem.
