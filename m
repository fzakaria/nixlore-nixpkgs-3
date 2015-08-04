From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 17:58:07 +0000
Message-ID: <9110.c127692689@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127692689
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Just to give some feedback, as a test, I tried to rename my [`~/.config/fontconfig/fonts.conf`](https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127650850) to `~/.config/fontconfig/conf.d/60-nixos-generic-aliases.conf` (removing the `binding="strong"` attributes) but `fc-match` failed to match the proportional IPA fonts.

In the same file, putting `binding="same"` to the `alias` tag makes `fc-match` match the proportional IPA fonts.

Please ignore if it is not relevant information.
