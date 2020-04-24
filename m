From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Khronos Vulkan Samples not running
Date: Fri, 24 Apr 2020 19:28:10 +0000
Message-ID: <85817.c619200028@nixpkgs.nixlore.dev>
In-Reply-To: <85817@nixpkgs.nixlore.dev>
References: <85817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85817#issuecomment-619200028
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll frequently run into this problem when using `dlopen` with nix-packaged libraries. You have a few different reasonable options to address it:

1. Place the library in `LD_LIBRARY_PATH` in the runtime environment, as you've done. This is easy, and convenient when initially experimenting with someone else's code, but impermanent, and an ugly hack if you distribute your software that way.
2. Add the library to the rpath embedded in the binary, either after the fact with `patchelf` or by telling your linker to do so when building. Because it avoids a wrapper script, this is the preferred approach in nixpkgs when the dlopen can't be avoided, e.g. for proprietary software.
3. Replace the use of `dlopen` with conventional dynamic linking. This will allow Nix's usual mechanisms to Just Work, and should be preferred whenever possible.
