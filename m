From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCodium desktop file specifies wrong StartupWMClass
Date: Thu, 14 May 2020 08:08:44 +0000
Message-ID: <87768.c628469101@nixpkgs.nixlore.dev>
In-Reply-To: <87768@nixpkgs.nixlore.dev>
References: <87768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87768#issuecomment-628469101
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised `xprop` says that the `WM_CLASS` is `vscodium`. After all, for `vscode` it seems to be `code`, as [some digging in the interwebz shows](https://github.com/Microsoft/vscode/issues/65460#issuecomment-450215432), and as I also just tested on my system:
```
WM_CLASS(STRING) = "code", "Code"
```
After all, the executable for vscode is `code` and for vscodium it's `codium`.

Nevertheless, I can reproduce your `xprop` output. Since I don't know whether that could be changed, it's probably easier to simply change the `.desktop` file. Will push a PR in a moment.
