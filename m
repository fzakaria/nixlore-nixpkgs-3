From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Fri, 01 May 2020 14:20:38 +0000
Message-ID: <84117.c622407403@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-622407403
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get yuzu to detect nixpkgs provided `unicorn-emu` by passing `-DYUZU_USE_BUNDLED_UNICORN=OFF` as a CMake flag, however that [fails to compile](https://gist.github.com/IvarWithoutBones/d1d5af8c5096d7b7507fbf8a209fda6e). I'm guessing because the latest stable release (the one in nixpkgs) is `1.0.1`, from 3 years ago while yuzu needs newer functions. EDIT: Found [this comment](https://github.com/yuzu-emu/yuzu/issues/3066#issuecomment-568781233), guess they added some features themselves?

I've added a few CMake flags [which their CI uses](https://github.com/yuzu-emu/yuzu/blob/3a13552db854036db4267ed21ce1e3f7f000568a/.ci/scripts/linux/docker.sh), as we would be missing out on Discord presence and webengine support otherwise. I noticed `-DYUZU_ENABLE_COMPATIBILITY_REPORTING` in there, but i thought we'd better not add that as they don't want outdated compatibility reports on fixed git revs. Note that `rapidjson` is included as it's required for Discord presence. Both of these flags are disabled by default.

I also noticed we don't wrap `yuzu-cmd` (cli binary this produces as well) for Vulkan support, so I've done that.
