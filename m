From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add ODROID-XU{3,4} support
Date: Mon, 20 Mar 2017 08:19:45 +0000
Message-ID: <24112.c287697876@nixpkgs.nixlore.dev>
In-Reply-To: <24112@nixpkgs.nixlore.dev>
References: <24112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24112#issuecomment-287697876
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I don't add any of those bootloaders that want to be located in random sectors of the boot device to the multiplatform image, but rather expect the users to do that themselves. Reason being that there will be conflicts once multiple boards with the same SoC, and increases the risk of running some incorrect U-Boot accidentally, which could potentially (but probably unlikely) cause hardware damage.

Packaging the boot blobs separately sounds good to me.
