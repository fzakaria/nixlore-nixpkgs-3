From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 16:02:11 +0000
Message-ID: <5194.c65810092@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65810092
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We delete it from the upstream config because we load the user `config.d` ourselves. https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl#L31 If DEs need `fonts.conf` too, we can easily add a line in there. I just didn't know what DEs use or how to find out. (Changing that file should fortunately cause almost no rebuilds.)
