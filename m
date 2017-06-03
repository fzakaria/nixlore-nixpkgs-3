From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons in KDE applications running outside Plasma
Date: Sat, 03 Jun 2017 09:41:44 +0000
Message-ID: <25762.c305964307@nixpkgs.nixlore.dev>
In-Reply-To: <25762@nixpkgs.nixlore.dev>
References: <25762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25762#issuecomment-305964307
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if that variable somehow got a sane default though. Okular for instance works ok without it (lots of icons missing, but not that big a deal actually). BUT - startup time is affected due to how icon lookup works: Without `QT_QPA_PLATFORMTHEME` set okular makes 400k+ stat calls looking for icons. With the variable set this is reduced to 9k and startup time is at least cut in half...

EDIT: seems it's set if `config.programs.qt5ct.enable` is true.
