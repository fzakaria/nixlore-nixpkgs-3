From: "cmhe" <cmhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run x86 binaries on x86_64 (Exec format error)
Date: Wed, 28 Nov 2018 21:54:20 +0000
Message-ID: <51097.c442619298@nixpkgs.nixlore.dev>
In-Reply-To: <51097@nixpkgs.nixlore.dev>
References: <51097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51097#issuecomment-442619298
X-GitHub-Login: cmhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved it now for me.

Instead of using the 'linuxPackages_testing_hardened' 4.20 linux kernel I switched back to 'linuxPackages_4_19' 4.19.2 kernel and now executing 32 binaries work again.

So I guess the hardened kernel does not support executing 32 bit binaries.

Does it make sense to have some kind of visible warning here?

I normally would not have used the hardened kernel, if that wouldn't have been the only 4.20 version is I get. Its not clear to me when and how those changes in master appear in my nixpkgs/nixos channel (I am on unstable). I would like to use the master branch directly, but I haven't figured out how to best do that yet.
