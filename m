From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: fix Darwin build
Date: Wed, 01 May 2019 16:22:33 +0000
Message-ID: <60621.c488331250@nixpkgs.nixlore.dev>
In-Reply-To: <60621@nixpkgs.nixlore.dev>
References: <60621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60621#issuecomment-488331250
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked deeper at the build system in `stlink`, and it seems like the static library usage on Darwin is intentional and supports their binary releases. I think the easiest solution is to provide the static version of libusb (PR updated to do this). The nixpkgs documentation on `dontDisableStatic` doesn't give much of a guideline of when it's appropriate, but hopefully this is a valid use.
