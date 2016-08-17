From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura packages are organized confusingly
Date: Wed, 17 Aug 2016 10:25:24 +0000
Message-ID: <17787.c240373301@nixpkgs.nixlore.dev>
In-Reply-To: <17787@nixpkgs.nixlore.dev>
References: <17787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17787#issuecomment-240373301
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't install plugins into your system path. Instead, install just `zathura` -- it's a wrapper that installs `zathura_djvu`, `zathura_ps` and `zathura_pdf_mupdf` (or `zathura_pdf_poppler` if you pass `useMupdf = false` to it). Unfortunately we still haven't done so that you can choose plugins more granularly, but it can be trivially implemented if needed.
