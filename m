From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: cc.find_library doesn't work
Date: Thu, 26 Apr 2018 12:53:49 +0000
Message-ID: <39547.c384630427@nixpkgs.nixlore.dev>
In-Reply-To: <39547@nixpkgs.nixlore.dev>
References: <39547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39547#issuecomment-384630427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right, so meson uses linker so it recognises `LIBRARY_PATH` https://github.com/mesonbuild/meson/issues/217#issuecomment-210229040

I believe our setup hook sets `LD_LIBRARY_PATH` or something, why does not the linker used by meson recognise it? 

How does `AC_CHECK_LIB` work?
