From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make using separate debugging info easier.
Date: Tue, 20 Sep 2016 20:08:12 +0000
Message-ID: <15539.c248418818@nixpkgs.nixlore.dev>
In-Reply-To: <15539@nixpkgs.nixlore.dev>
References: <15539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15539#issuecomment-248418818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would still be automatizable, as e.g. for stuff built without substitutes we've got:

```
nix-store --realize "$(nix-store -q --deriver /path/to/your/executable)!debug"
```

but certainly I don't think there's any "perfectly pure" way as simple as this PR (which makes it tempting).
