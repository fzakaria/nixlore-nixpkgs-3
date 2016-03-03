From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice depends on kdelibs by default.
Date: Thu, 03 Mar 2016 18:08:44 +0000
Message-ID: <13651.c191890663@nixpkgs.nixlore.dev>
In-Reply-To: <13651@nixpkgs.nixlore.dev>
References: <13651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13651#issuecomment-191890663
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a bit too intrusive dependency for people who doesn't use KDE (I use XFCE, for example) and they don't want whole `kdelibs` (which also pulls a long tail of dependencies into my environment) just for so called "KDE integration" in Libreoffice which is actually useless here.
> 
> But it might be good to implement something like this into `libreoffice` or any other package expression which deserves it:
> 
> ``` py
> # pseudocode, it might be too shameful to post my poorly written nix code, while I'm still learning it
> if ( services.xserver.kde.enabled == true ) {
> ```

Well, technically you could build things from NixPkgs independently on 
how (and whether) you use NixOS. It is possible to add an option as an
extra argument, though.

On the other hand, this would mean that Hydra would need to build
2 versions of LibreOffice. @edolstra, is it a good idea?

Is there anyone actually using the KDE integration, by the way?
