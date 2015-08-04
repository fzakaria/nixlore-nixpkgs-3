From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 18:14:39 +0000
Message-ID: <9110.c127697486@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127697486
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to give some feedback, as a test, I tried to rename my ~/.config/fontconfig/fonts.conf to ~/.config/fontconfig/conf.d/60-nixos-generic-aliases.conf (removing the binding="strong" attributes) but fc-match failed to match the proportional IPA fonts.

The filename should only affect the order a file is loaded in compared to other files in the same directory. Though, come to think of it, that may hose my fix. I will have to think on this more.

If `binding="same"` works, then probably some file that ships with `fontconfig` or `fontconfig-ultimate` is probably using `binding="strong"` where it should not.
