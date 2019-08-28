From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 15:12:02 +0000
Message-ID: <67613.c525790242@nixpkgs.nixlore.dev>
In-Reply-To: <67613@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#issuecomment-525790242
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm intrigued by where the python code is in this application.
> 
> I think it gets packaged into the binary as a resource. Depending on how the app is started (out of the build directory or not) it gets loaded via the resource or directly from the file system: https://github.com/Yubico/yubikey-manager-qt/blob/master/ykman-gui/main.cpp#L58-L70

Yes it does generate a `resources.qrc` during the build with that python script as an input.
Though I'm wondering this, does the shebang get corrected before it gets embedded?
If not that would introduce an impurity relying on python being in the environment.
