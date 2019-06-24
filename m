From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt macdeploytool complains about not finding qmlimportscanner
Date: Mon, 24 Jun 2019 11:28:55 +0000
Message-ID: <63093.c504970310@nixpkgs.nixlore.dev>
In-Reply-To: <63093@nixpkgs.nixlore.dev>
References: <63093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63093#issuecomment-504970310
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @matthewbauer! I tried withyour latestchanges from #63707. The fact that Qt 5.12 now works on Darwin again is great news! However, this issue seems to not be resolved. Now the `macdeploytool` does not bail out inmmediately as it did before. It does indeed do something for a while, but then later I get:
```
ERROR: qmlimportscanner not found at "/nix/store/664ndbhqpiniz6092i24kdf7wd09wrcr-qttools-5.11.3-dev/bin/qmlimportscanner"
ERROR: Rebuild qtdeclarative/tools/qmlimportscanner
```
Maybe there is some other part of the code where it is missing the path correction?

Thanks a lot!
