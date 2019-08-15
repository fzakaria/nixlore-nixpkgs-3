From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: warnings, quirks
Date: Thu, 15 Aug 2019 17:17:47 +0000
Message-ID: <66093.c521722432@nixpkgs.nixlore.dev>
In-Reply-To: <66093@nixpkgs.nixlore.dev>
References: <66093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66093#issuecomment-521722432
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the font issue as well, but it's not exactly specific to Firefox on Wayland it's less prevalent but on some sites where they didn't properly set a font-family you'll see the same font as what appears for most of firefox on wayland. After debugging the issue I added the following to `~/.config/fontconfig/fonts.conf`
```
<?xml version='1.0'?>
<!DOCTYPE fontconfig SYSTEM 'fonts.dtd'>
<fontconfig>
    <match target="pattern">
        <test qual="any" name="family">
            <string>-moz-default</string>
        </test>
        <edit mode="prepend" name="family">
            <string>Noto Sans</string>
        </edit>
    </match>
</fontconfig>
```
You can replace `Noto Sans` with your preferred font of choice and that will get picked up for rendering the Firefox chrome as well as being the default font on a page that hasn't set something.

Obviously this is a workaround, probably the Firefox package should inject this rule using the configured default font of the system into the global fontconfig. Alternatively this might but an issue for Mozilla, I'm not totally sure.
