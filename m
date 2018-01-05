From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bashburn write problem
Date: Fri, 05 Jan 2018 14:45:33 +0000
Message-ID: <33464.c355571245@nixpkgs.nixlore.dev>
In-Reply-To: <33464@nixpkgs.nixlore.dev>
References: <33464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33464#issuecomment-355571245
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works after setting cd-writer to /dev/sr0 and installing cdrkit and pointing the cdburning command from
`/nix/store/vld9x3hl7qwks5vng62fqa164mgg000h-xorriso-1.4.8/bin/xorriso -as cdrecord` to `/home/mcd/.nix-profile/bin/cdrecord`.

I think this is either a bug in xorriso (not mimicking cdrecord correctly), or bashburn expecting some older parameters, which were removed (from cdrecord and xorriso), to exist.

@nckx Can you check where the problem is?
