From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: fix darwin build
Date: Tue, 02 Jan 2018 19:01:02 +0000
Message-ID: <33341.c354847910@nixpkgs.nixlore.dev>
In-Reply-To: <33341@nixpkgs.nixlore.dev>
References: <33341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33341#issuecomment-354847910
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

I'm curious, though-- do you know why [these values](https://github.com/NixOS/nixpkgs/blob/046f091e0d9853a81ce4d484a75cfa1b5fc9347d/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L46) aren't doing the right thing here? Are they being set correctly?

* It includes `/lib` in `CMAKE_INSTALL_NAME_DIR` quite explicitly, which seems to be removed here
* It defaults to `$prefix/lib` which seems.. strange? Should it be based on `lib` output instead?
