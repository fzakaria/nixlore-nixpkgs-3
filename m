From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Fri, 17 Oct 2014 18:33:51 +0000
Message-ID: <4493.c59555860@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-59555860
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong, we should not configure programs by making wrappers, but by providing configuration files, such as .Xresources and using xrdb/xmerge to load it.

Otherwise, yes, we could think of making ~/.nixpkgs/config.nix a part of a module, but I think we should look at this issue after. I have always been inclined avoid breaking previous stuff, but here we are bootstraping a new way to deal with the user environment, and I do not want that to be blocked on a non-existent issue.  Currently ~/.nixpkgs/config.nix solves another problem which is selecting packages, and a nix user environment is about configuring these packages.
