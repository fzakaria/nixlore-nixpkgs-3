From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCF fonts no longer selectable via lxappearance or via termite config
Date: Tue, 28 Feb 2017 10:46:05 +0000
Message-ID: <22607.c283006345@nixpkgs.nixlore.dev>
In-Reply-To: <22607@nixpkgs.nixlore.dev>
References: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607#issuecomment-283006345
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar problem with Terminus.
After recent upgrade systemd-vconsole-setup service failed, saying it can't find "Lat12-Terminus14" font. `fc-list | grep -i terminus` gives the list of 36 files:
```
/nix/store/0j3zip2plzxff93sbraqlsc1hqd42lbq-terminus-font-4.40/share/fonts/terminus/ter-120b.pcf.gz: Terminus:style=Bold
/nix/store/0j3zip2plzxff93sbraqlsc1hqd42lbq-terminus-font-4.40/share/fonts/terminus/ter-118n.pcf.gz: Terminus:style=Regular
/nix/store/0j3zip2plzxff93sbraqlsc1hqd42lbq-terminus-font-4.40/share/fonts/terminus/ter-128n.pcf.gz: Terminus:style=Regular
/nix/store/0j3zip2plzxff93sbraqlsc1hqd42lbq-terminus-font-4.40/share/fonts/terminus/ter-120n.pcf.gz: Terminus:style=Regular
...
```
Changing i18n.consoleFont to one of them doesn't solve the problem. /etc/fonts/conf.d doesn't contain any terminus configs.

BTW, what name should be used in this option? What's the convention here?
