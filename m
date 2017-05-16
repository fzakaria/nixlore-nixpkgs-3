From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit contains a forbidden reference to /tmp/nix-build-qtwebkit-5.6.2.drv-0
Date: Tue, 16 May 2017 13:49:20 +0000
Message-ID: <25585.c301788097@nixpkgs.nixlore.dev>
In-Reply-To: <25585@nixpkgs.nixlore.dev>
References: <25585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25585#issuecomment-301788097
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there's a simple hack that makes the standard patchelf phase remove the reference:
```
preFixup = ''rm -rf "$(pwd)" '';
```

I suppose that's a good enough workaround for now?  (If accompanied by explanation in comment.)
