From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Tue, 07 Jun 2016 11:26:27 +0000
Message-ID: <16026.c224252692@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-224252692
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The options are reflected in `/etc/fonts/conf.d/60-nixos-generic-alias.conf`, but somehow fontconfig is not following it.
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
    <family>Source Code Pro</family>
  </prefer>
</alias>


</fontconfig>

```
