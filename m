From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: use from gcc6
Date: Mon, 25 Sep 2017 17:32:50 +0000
Message-ID: <29758.c331954780@nixpkgs.nixlore.dev>
In-Reply-To: <29758@nixpkgs.nixlore.dev>
References: <29758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29758#issuecomment-331954780
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libgcj.so` is in `$lib` and it's getting several references to `$out` within string messages.  BTW, Hydra won't finish it even on Darwin, though it's due to log length :-) https://hydra.nixos.org/build/61797980
