From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Thu, 20 Jul 2017 13:08:22 +0000
Message-ID: <22810.c316697470@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-316697470
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we package dyld https://opensource.apple.com/tarballs/dyld/dyld-421.1.tar.gz and patch `#define MAX_MACH_O_HEADER_AND_LOAD_COMMANDS_SIZE (32*1024)`? Nix wins :dagger: 

But this probably means we have to bump our SDK to 10.12
