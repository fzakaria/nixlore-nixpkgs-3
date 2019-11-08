From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Fri, 08 Nov 2019 00:05:15 +0000
Message-ID: <70520.c551323373@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-551323373
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add a libinput module option as well for it.

```
config.services.xserver.libinput.quirks = [
''
[Section touchpad pressure]
MatchUdevType=touchpad
MatchName=*SynPS/2 Synaptics TouchPad
MatchDMIModalias=dmi:*svnLENOVO:*:pvrThinkPadX1Carbon4th*
AttrPressureRange=45:40
''];
```
something like that, you mean?  It's a good idea (I'd be happy to try it as soon as I have the bandwidth), but I think it could be tackled as a separate PR instead of coupling to this one.   It's not that hard to set `environment.etc."libinput/local-overrides.quirks" ` in configuration.nix, so although it'd maybe make things prettier/more disoverable/more semantic, it wouldn't actually unlock any new capabilities.
