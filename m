From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Tue, 18 Dec 2018 22:05:51 +0000
Message-ID: <50596.c448388450@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#issuecomment-448388450
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I think I have managed to make the fixes on my own. Apparently, what I learned is that libgcc.a is still required in a clang build if GNU Binutils are used for linking. I modified the bintools package in such a way that the required libgcc.a can be found.

Another problem I ran into is that the `asm/types.h` header can no longer be found when I try to compile GNU Hello with bionic. This is most likely caused by a slightly different sysroot directory organization in the Android NDK. I modified the bionic expression in such a way that these target specific ASM headers are copied in the right locations.

After making these modifications I have successfully compiled GNU Hello for aarch64 on Android.

Since I'm not using this stuff extensively, let me know if there is anything else that may require fixing. My changes are in revision 5142862

I think everything now is fixed and there are, as far as I can see, no breaking changes so I believe there is nothing preventing me from removing the WIP status of this pull request.
