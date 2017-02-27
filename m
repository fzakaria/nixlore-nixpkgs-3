From: "margaretjoanmiller" <margaretjoanmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc linking issues
Date: Mon, 27 Feb 2017 02:45:57 +0000
Message-ID: <23203.c282614970@nixpkgs.nixlore.dev>
In-Reply-To: <23203@nixpkgs.nixlore.dev>
References: <23203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23203#issuecomment-282614970
X-GitHub-Login: margaretjoanmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Oh shoot that was it. I was adding "${HOME}/.nix-profile/lib" to "LD_LIBRARY_PATH" in my `.zshrc` when I was testing the Alacritty terminal (which I didn't end up using due to its issues with bitmap fonts). Removing this from my "LD_LIBRARY_PATH" solved the issue. Thanks :smile:
