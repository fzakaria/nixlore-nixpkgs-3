From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Sat, 02 Nov 2019 16:42:09 +0000
Message-ID: <72597.c549060492@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549060492
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You now need to set `programs.gnupg.agent.enable = true` since https://github.com/NixOS/nixpkgs/pull/71095

It doesn't help that gnupg tries to automatically start a completely useless version of `gpg-agent` which doesn't have any pinentry.
