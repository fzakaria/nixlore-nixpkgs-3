From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Thu, 09 Jun 2016 13:57:34 +0000
Message-ID: <16026.c224902482@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224902482
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$XDG_CONFIG_HOME` is not set on my system. Should it be?

After setting `$XDG_CONFIG_HOME`:
``` shell
$ export XDG_CONFIG_HOME=~/.config
```
And saving `$XDG_CONFIG_HOME/fontconfig/fonts.conf` with the contents:
``` xml
<?xml version='1.0'?>
<!DOCTYPE fontconfig SYSTEM 'fonts.dtd'>
<fontconfig>

  <!-- Default fonts -->
  <alias>
    <family>sans-serif</family>
    <prefer>
      <family>Source Sans Pro</family>
    </prefer>
  </alias>

  <alias>
    <family>serif</family>
    <prefer>
      <family>Source Serif Pro</family>
    </prefer>
  </alias>

  <alias>
    <family>monospace</family>
    <prefer>
      <family>Ubuntu Mono</family>
    </prefer>
  </alias>

</fontconfig>
```
And rebuilding the font information caches (as a normal user) with the command:
``` shell
$ fc-cache -rv
```
The default fonts are not changed:
``` shell
$ fc-match monospace
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"

$ fc-match sans-serif
DejaVuSans.ttf: "DejaVu Sans" "Book"

$ fc-match serif
DejaVuSerif.ttf: "DejaVu Serif" "Book"
```
