From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: fix GUI not being built
Date: Sun, 16 Oct 2016 08:51:27 +0000
Message-ID: <19584.c254035199@nixpkgs.nixlore.dev>
In-Reply-To: <19584@nixpkgs.nixlore.dev>
References: <19584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19584#issuecomment-254035199
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current nix expression works (at least for me). So why the change of the dependency on Qt5? 

The dependency on `qt5.qtbase` in `buildInputs` has been discussed in https://github.com/NixOS/nixpkgs/pull/18871. See in particular the comment from  @dezgeg https://github.com/NixOS/nixpkgs/pull/18871#discussion_r80229866.:

> Actually you should just move it outside the list, like:
> 
> ] ++ optional withGUI qt5.qtbase;
> 
> ...because now you have a one-element list containing qt5.qtbase in buildInputs, which confuses mkDerivation.

With that `qt5.qtbase` is enough for building the GUI of `mkvtoolnix`.
