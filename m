From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Wed, 16 Jan 2019 16:10:02 +0000
Message-ID: <1000.c454836894@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-454836894
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work for me on nixos even with `.aspell-conf`. I'm using `nixos https://nixos.org/channels/nixos-unstable`

```
marek@nixos-mainframe λ ~/Dotfiles (master●)   
❯❯❯ which aspell
/home/marek/.nix-profile/bin/aspell

marek@nixos-mainframe λ ~/Dotfiles (master●)   
❯❯❯ cat ~/.aspell-conf 
data-dir /home/marek/.nix-profile/lib/aspell

marek@nixos-mainframe λ ~/Dotfiles (master●)   
❯❯❯ ls /home/marek/.nix-profile/lib/aspell 
ccpp.amf             cp1255.cmap        iso-8859-10.cmap  iso-8859-2.cset  ispell             spell
comment.amf          cp1255.cset        iso-8859-10.cset  iso-8859-3.cmap  koi8-r.cmap        split.kbd
context-filter.info  cp1256.cmap        iso-8859-11.cmap  iso-8859-3.cset  koi8-r.cset        standard.kbd
context-filter.la    cp1256.cset        iso-8859-11.cset  iso-8859-4.cmap  koi8-u.cmap        tex.amf
context-filter.so    cp1257.cmap        iso-8859-13.cmap  iso-8859-4.cset  koi8-u.cset        tex-filter.info
cp1250.cmap          cp1257.cset        iso-8859-13.cset  iso-8859-5.cmap  none.amf           tex-filter.la
cp1250.cset          cp1258.cmap        iso-8859-14.cmap  iso-8859-5.cset  nroff.amf          tex-filter.so
cp1251.cmap          cp1258.cset        iso-8859-14.cset  iso-8859-6.cmap  nroff-filter.info  texinfo.amf
cp1251.cset          dvorak.kbd         iso-8859-15.cmap  iso-8859-6.cset  nroff-filter.la    texinfo-filter.info
cp1252.cmap          email.amf          iso-8859-15.cset  iso-8859-7.cmap  nroff-filter.so    texinfo-filter.la
cp1252.cset          email-filter.info  iso-8859-16.cmap  iso-8859-7.cset  perl.amf           texinfo-filter.so
cp1253.cmap          email-filter.la    iso-8859-16.cset  iso-8859-8.cmap  sgml.amf           url.amf
cp1253.cset          email-filter.so    iso-8859-1.cmap   iso-8859-8.cset  sgml-filter.info
cp1254.cmap          html.amf           iso-8859-1.cset   iso-8859-9.cmap  sgml-filter.la
cp1254.cset          html-filter.info   iso-8859-2.cmap   iso-8859-9.cset  sgml-filter.so

marek@nixos-mainframe λ ~/Dotfiles (master●)   
❯❯❯ echo "hi theree" | aspell -a
Error: No word lists can be found for the language "en_US".
```
