From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 15:32:49 +0000
Message-ID: <9110.c127650850@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127650850
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research, it seems that priorities for families alias are set by the order of parsing conf files.
`98-nixos.conf` being one of the last files read, its settings get the lowest priority.

But there is a `binding` property that when set to `strong` forces priority of configuration rules.
I tried with a user defined `~/.config/fontconfig/fonts.conf` as below:
```
<?xml version='1.0'?>
<!DOCTYPE fontconfig SYSTEM 'fonts.dtd'>
<fontconfig>
  <alias binding="strong">
    <family>serif</family>
    <prefer>
      <family>DejaVu Serif</family>
      <family>IPAPMincho</family>
      <family>Baekmuk Batang</family>
    </prefer>
  </alias>
  <alias binding="strong">
    <family>sans-serif</family>
    <prefer>
      <family>DejaVu Sans</family>
      <family>IPAPGothic</family>
      <family>Baekmuk Dotum</family>
    </prefer>
  </alias>
  <alias binding="strong">
    <family>monospace</family>
    <prefer>
      <family>DejaVu Sans Mono for Powerline</family>
      <family>IPAGothic</family>
      <family>Baekmuk Dotum</family>
    </prefer>
  </alias>
</fontconfig>
```
And `fc-match` matches correctly the preferred fonts:
```
> fc-match sans -s 
DejaVuSans.ttf: "DejaVu Sans" "Book"
DejaVuSans-Bold.ttf: "DejaVu Sans" "Bold"
DejaVuSans-Oblique.ttf: "DejaVu Sans" "Oblique"
DejaVuSans-BoldOblique.ttf: "DejaVu Sans" "Bold Oblique"
LiberationSans-Regular.ttf: "Liberation Sans" "Regular"
luxisr.ttf: "Luxi Sans" "Regular"
ipagp.ttf: "IPA Pゴシック" "Regular"
dotum.ttf: "Baekmuk Dotum" "Regular"
....
```
I suppose that adding `binding="strong"` to the `alias` tags for `defaultFonts` in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/fontconfig.nix should make it work as expected for most of users. (what is the point to set default fonts if they have the lowest priority?)

I am pretty new to NixOS and don't know yet how to make changes to local configuration modules.
If someone could point to some documentation or update https://nixos.org/wiki/NixOS_Modifying_Modules , I will be very happy to test the changes and submit a patch if it works as expected.
