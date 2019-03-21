From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Thu, 21 Mar 2019 22:08:59 +0000
Message-ID: <57770.c475421961@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-475421961
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Sorry, been busy these last days. Is there any way I can help debugging this? Right now, I am just getting by setting the `VK_ICD_FILENAMES` variable to the old driver, but it's a flimsy patch. 

Ran some tests by using `--rollback` between the old and new versions, and I can confirm the issue is not with the kernel, or at least per se. Using the newest drivers in the newest kernel, or the older drivers in the newest kernel just produces the same result. 

Some further tests reveal as well that my patch to augment the `DefaultLimitNOFILE` variable only causes a rendering crash with the newest driver on the newest kernel, but using the older drivers with the newest kernel works just right. Funnily enough, the newer drivers with the older kernel with the patch in place still work badly (expected behaviour of the newest drivers, regardless of configuration), but at least they do not cause a crash.
