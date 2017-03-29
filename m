From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impure path when trying to build opencv with cuda
Date: Wed, 29 Mar 2017 06:28:12 +0000
Message-ID: <21994.c289995551@nixpkgs.nixlore.dev>
In-Reply-To: <21994@nixpkgs.nixlore.dev>
References: <21994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21994#issuecomment-289995551
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered the exact same problem on Arch Linux. I would guess [These code in opencv's CMakeLists](https://github.com/opencv/opencv/blob/f34b2f7b8d10271d0e16bcab174bdacd51365f4f/CMakeLists.txt#L137-L163) causes problem, because Arch Linux also have /lib64/libz.so and opencv's cmake detects it.
