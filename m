From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: build using Qt mkDerivation
Date: Wed, 28 Aug 2019 14:45:01 +0000
Message-ID: <67613.c525778289@nixpkgs.nixlore.dev>
In-Reply-To: <67613@nixpkgs.nixlore.dev>
References: <67613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67613#issuecomment-525778289
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm intrigued by where the python code is in this application.

I think it gets packaged into the binary as a resource. Depending on how the app is started (out of the build directory or not) it gets loaded via the resource or directly from the file system: https://github.com/Yubico/yubikey-manager-qt/blob/master/ykman-gui/main.cpp#L58-L70
