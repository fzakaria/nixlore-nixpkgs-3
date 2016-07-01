From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Fri, 01 Jul 2016 16:19:38 +0000
Message-ID: <16641.c229988432@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-229988432
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've [upgraded](https://github.com/LumiGuide/nixpkgs/commit/7aab64d163e1a0898d15205d06e0c096de58beb2) virtualbox and the guest-additions to 5.0.24 but the problem remains. 

For me xorg also crashes when switching from tty7 to tty1 and back. This is the log at the time of the crash:

```
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: Assertion failed!
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: rc
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: at vboxEnableVbva (/mnt/tinderbox/add-5.0/src/VBox/Additions/x11/vboxvideo/vbva.c:221)
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: Failed to enable screen update reporting for at least one virtual monitor.
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: (EE)
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: Fatal server error:
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: (EE) Assertion(EE)
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: (EE)
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: Please consult the The X.Org Foundation support
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]:          at http://wiki.x.org
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]:  for help.
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: (EE) Please also check the log file at "/var/log/X.0.log" for additional information.
Jul 01 18:14:19 bas.van.dijk.lumi display-manager-start[590]: (EE)
Jul 01 18:14:20 bas.van.dijk.lumi display-manager-start[590]: (EE) Server terminated with error (1). Closing log file.
```
