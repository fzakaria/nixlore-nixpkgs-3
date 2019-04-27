From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client asks to connect accounts after each reboot
Date: Sat, 27 Apr 2019 14:36:31 +0000
Message-ID: <60012.c487291158@nixpkgs.nixlore.dev>
In-Reply-To: <60012@nixpkgs.nixlore.dev>
References: <60012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60012#issuecomment-487291158
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, apparently `qtkeychain` builds `libsecret.cpp.o` even when `libsecret` is not supported:

https://github.com/frankosterfeld/qtkeychain/blob/e7118623a44485c173cc43e7386725c8cfec0842/CMakeLists.txt#L150-L166

Will open a PR soon.
