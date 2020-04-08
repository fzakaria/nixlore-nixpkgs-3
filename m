From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 08 Apr 2020 17:29:11 +0000
Message-ID: <83874.c611089460@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-611089460
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like a different crash than the one I observed. Note the presence of `libvk_swiftshader.so` in my backtrace. Oddly the crash doesn't seem to occur when I install swiftshader to my user profile so both it and my intel GPU are visible; only when I set `VK_ICD_FILENAMES` in the environment to force only swiftshader to be visible do things go awry. vkcube works fine regardless.

I think these are swiftshader bugs and probably don't need to block the merge of the package, particularly as actual graphics applications seem to work fine, and installation for graceful discovery by regular vulkan apps seems to work great.
