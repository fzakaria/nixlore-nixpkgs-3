From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 19:52:37 +0000
Message-ID: <9840.c139912860@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139912860
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, libGL loads drivers by `dlopen`, IIRC. Those are also affected by our RPATHs and stuff. It's a bit more difficult than I anticipated, because we can't choose the dynamic loader (loading algorithm) per library.
