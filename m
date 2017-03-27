From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Mon, 27 Mar 2017 15:17:15 +0000
Message-ID: <24197.c289485830@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-289485830
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an explanation of how that was done? Or do you have some pointers?

Either way, I think there are two issues here:
1. `gcc` on Darwin might not work as well as it should (due to your `libstdc++` issue and maybe others)
2. `gfortran` on Darwin is broken for any downstream dependencies that want `libgfortran`

I'm more concerned about #2 for now, but getting the whole thing running smoothly on #1 as well would be nice.
