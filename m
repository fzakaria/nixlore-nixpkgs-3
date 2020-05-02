From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase,kbfs,keybase-gui: 5.3.1 -> 5.4.2
Date: Sat, 02 May 2020 12:51:21 +0000
Message-ID: <86185.c622948935@nixpkgs.nixlore.dev>
In-Reply-To: <86185@nixpkgs.nixlore.dev>
References: <86185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86185#issuecomment-622948935
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed this special treatment for Darwin:

https://github.com/NixOS/nixpkgs/blob/2c1d9afe876df2e49882f21213a1b2acae30f69a/pkgs/top-level/all-packages.nix#L4488-L4495

Introduced in #44698

Headers don't seem to have changed between Keybase versions, so I think we're good:

- old: https://github.com/keybase/client/blob/68bb8c893c5214040d86ea36f2f86fbb7fac8d39/go/chat/attachments/preview_darwin.go#L7
- 5.4.2: https://github.com/keybase/client/blob/7b0bbf1e3c9485eb2e8471752984bac7b043a1e3/go/chat/attachments/preview_darwin.go#L7

But I don't *really* understand what's going on there, and I can't test on Darwin. It might be worth testing on Darwin if someone can. :man_shrugging:
