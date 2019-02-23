From: "a-schaefers" <a-schaefers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Sat, 23 Feb 2019 20:48:46 +0000
Message-ID: <28221.c466692893@nixpkgs.nixlore.dev>
In-Reply-To: <28221@nixpkgs.nixlore.dev>
References: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221#issuecomment-466692893
X-GitHub-Login: a-schaefers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a real problem that I too have run into. For example, If you build Emacs with:

`myEmacs = (pkgs.emacs.override {withGTK3=false; withGTK2=false; withX=true;});`

xrdb ~/.Xresources # will not apply settings to Emacs.

I have run into the same problem with other x-toolkit applications, like urxvt. I'm not sure the problem is with Emacs.
