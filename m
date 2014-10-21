From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx not detecting the fcitx-anthy plugin
Date: Tue, 21 Oct 2014 03:32:28 +0000
Message-ID: <4550.c59874371@nixpkgs.nixlore.dev>
In-Reply-To: <4550@nixpkgs.nixlore.dev>
References: <4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4550#issuecomment-59874371
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FCITXDIR will not work because each plugin will be installed into a different directory.  If there was a FCITXPATH environment variable (like PATH) where you could specify multiple FCITXDIRs, then it might be able to be made to would work.

I'm thinking the only way to solve this problem on NIXOS is to get rid of the anthy plugin, and change the fcitx package itself so you can enable/disable plugins.  The anthy plugin will only be installed if you enable it in the fctix package's config.  

It will work similarly to how the firefox wrapper package works.

https://nixos.org/wiki/Enable_Browser_Plugins
