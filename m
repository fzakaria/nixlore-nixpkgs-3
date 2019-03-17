From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 19:21:21 +0000
Message-ID: <57770.c473705947@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473705947
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small and silly update: using the `VK_ICD_FILENAMES` to load the `radeon_icd.x86_64.json` of Mesa 18.3.1 makes all tests (yes, even the Steam ones, by launching Steam with the environment variable) run without a single issue, and doing the same with the one found in Mesa 18.3.4 causes the same issues. So yes, `radv` seems to be the culprit here, or at the very least, something in Mesa's latest Vulkan drivers. Packaging `amdvlk` and somehow allowing the users to select it as the default might mitigate this.

Looking at Mesa's Bugzilla, nobody seems to have filled a bug similar to mine, so I am not convinced it is a bug upstream, but it's definitely something with the `mesa-noglu-18.3.X-drivers` package.

@arianvp From my understanding, `amdvlk` is not part of the Mesa project. How could it be packaged?
