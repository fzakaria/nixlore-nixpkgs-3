From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Sat, 08 Sep 2018 02:47:37 +0000
Message-ID: <45728.c419607203@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-419607203
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, the backport policies are really about updating software, and updating software revisions for non-major updates. I don't know if a new module should be backported. it's kind of a lot of things, and the package has deviated considerably compared to how it worked prior to this PR.

SInce nix, nixos and modules can be composed pretty easily, I'm not sure this should be backported. Though the *version update* (only) could and probably should be backported. (Though it does not seem to have security fixes, it does have stability fixes.)

I'm not strictly against backporting this, but I'm not sure it should be. I'm don'T know about previous precedents of backports of non-trivial module updates. And then this would create such a precedent.

Thoughts, @vcunat?
