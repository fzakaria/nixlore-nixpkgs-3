From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Sat, 20 Apr 2019 18:02:57 +0000
Message-ID: <56621.c485147618@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-485147618
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change `[ table ]` to `[ table table-others ]` (ibus-table acts like a framework within a framework, and `table-others` provides some actual input methods using it). Then, use `ibus-setup` -> Input Method -> Add -> More... -> Others -> IPA-X-SAMPA (and maybe another to see the switching behaviour). Then, switch using the key combination from the preferences (I forget what the default is; maybe Ctrl-space).

Expected behaviour from IPA-X-SAMPA includes `I` ↦ `ɪ` and `@` ↦ `ə`.
