From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emojione: add fontconfig module
Date: Wed, 29 Nov 2017 15:32:21 +0000
Message-ID: <30936.c347896821@nixpkgs.nixlore.dev>
In-Reply-To: <30936@nixpkgs.nixlore.dev>
References: <30936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30936#issuecomment-347896821
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the right approach. I think we should add `fonts.fontconfig.overrides = [ "Noto Color Emoji" ];` that would generate the following config (with priority higher than 73):
```
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
  <match target="pattern">
    <edit name="family" mode="prepend">
      <string>Noto Color Emoji</string>
    </edit>
  </match>
</fontconfig>
```
