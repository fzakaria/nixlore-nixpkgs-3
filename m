From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice has broken desktop files: "Exec=..." contains bad filepath
Date: Thu, 23 Oct 2014 03:56:55 +0000
Message-ID: <3463.c60189864@nixpkgs.nixlore.dev>
In-Reply-To: <3463@nixpkgs.nixlore.dev>
References: <3463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3463#issuecomment-60189864
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reopen.

> - substituteInPlace "$f" --replace "Exec=libreoffice4.0" "Exec=$out/bin/soffice"
> - substituteInPlace "$f" --replace "Exec=libreoffice" "Exec=$out/bin/soffice"

This is not a fix! As you can see, Exec is already there in the original post. The problem is in malformed replace. You are replacing 4.0, but we have 4.3 now in nixos-unstable at least. Also I think that writing specific version is a bad idea also because of human factor. Somebody will definitely forget to update this string whith next version bump. Already did.

Also in the case of 4.3 the Exec is referencing not libreoffice4.3, but libreofficedev4.3. At least I have in resulting file now:

Exec=.../bin/sofficedev4.3 --writer
