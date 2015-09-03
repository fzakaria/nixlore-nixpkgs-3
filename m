From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go depending on procps?
Date: Thu, 03 Sep 2015 14:18:51 +0000
Message-ID: <9592.c137463721@nixpkgs.nixlore.dev>
In-Reply-To: <9592@nixpkgs.nixlore.dev>
References: <9592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9592#issuecomment-137463721
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the right thing here is to have a top-level logical `ps` attribute, which on linux evaluates to `procps`, on darwin evaluates to `adv_cmds` (or a single output of it, or whatever), and on other platforms evaluates to something sensible too. I doubt many things care about the specific `ps` implementation they get.
