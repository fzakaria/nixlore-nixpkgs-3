From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: files in /etc/static get garbage-collected, even though they probably shouldn't
Date: Sat, 08 Sep 2018 08:07:55 +0000
Message-ID: <46036.c419622255@nixpkgs.nixlore.dev>
In-Reply-To: <46036@nixpkgs.nixlore.dev>
References: <46036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46036#issuecomment-419622255
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a closer look, turns out, the derivations existed, but the files inside not. So the problem is not too exhaustive GC, but #46197.
