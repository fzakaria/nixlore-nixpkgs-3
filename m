From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: add libsecret support
Date: Sat, 27 Apr 2019 15:55:03 +0000
Message-ID: <60327.c487297267@nixpkgs.nixlore.dev>
In-Reply-To: <60327@nixpkgs.nixlore.dev>
References: <60327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60327#issuecomment-487297267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if [setting `LD_LIBRARY_PATH` in `nextcloud-client`](https://github.com/NixOS/nixpkgs/blob/028119189dbebef0563afa73352ac96e75232c3b/pkgs/applications/networking/nextcloud-client/default.nix#L39) is necessary anymore. The qtkeychain source code [looks like `dlopen`](https://github.com/frankosterfeld/qtkeychain/blob/e7118623a44485c173cc43e7386725c8cfec0842/libsecret.cpp#L308) but it [links against the library](https://github.com/frankosterfeld/qtkeychain/blob/e7118623a44485c173cc43e7386725c8cfec0842/CMakeLists.txt#L160) and `libsecret` is in its closure.

@ma27 do you think you could try it without the wrapper?
