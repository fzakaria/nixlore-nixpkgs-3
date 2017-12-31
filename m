From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dattobd: init at 0.10.3 [WIP]
Date: Sun, 31 Dec 2017 11:03:20 +0000
Message-ID: <33236.c354597829@nixpkgs.nixlore.dev>
In-Reply-To: <33236@nixpkgs.nixlore.dev>
References: <33236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33236#issuecomment-354597829
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no common code for packaging kernel modules because every project and their dog reimplements their custom build scripts.

But on a general level, you need to make it look in `${kernel.dev}/lib/modules/${kernel.modDirVersion}/build` instead of `/lib/modules/4.9.68/build`, e.g. as is done in:

https://github.com/NixOS/nixpkgs/blob/5997b4f3db89b738c498bb7786f2e95b3b9b5dcd/pkgs/os-specific/linux/rtlwifi_new/default.nix#L22

And similarly for `System.map`.
