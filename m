From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Sun, 16 Sep 2018 21:02:04 +0000
Message-ID: <46607.c421832891@nixpkgs.nixlore.dev>
In-Reply-To: <46607@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#issuecomment-421832891
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I'm all for letting the user choose which user / group to handle the service. The code you did is really cool. The only concern I have is the use of predefined ids, where I don't see really the need here. In addition, some comments in the file mentioned [to not go above uid 399](https://github.com/NixOS/nixpkgs/blob/f1c9d5cf23a40f362338b7aef0af5f5b9829cd0e/nixos/modules/misc/ids.nix#L333), and we are getting close to that.

So here's my thoughts:
- remove the predefined ids from the current code and we push the code like that.
- in the meantime, I'll open a thread on discourse to understand how predefined ids are working, in which situation they are useful and in which they are not. If the content of the thread indicates that predefined ids are useful in our current situation. then I'll open up a second PR to rectify this.

What do you think ?
