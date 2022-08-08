From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Mon, 08 Aug 2022 22:39:47 +0000
Message-ID: <55807.c1208691118@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-1208691118
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just feels like an incantation to me, i did it, but it's kind of just copy pasting stuff so that it works

`options = [ "uid=1000" "gid=100" "dmask=007" "fmask=117" ];` here I think I needed to change the gid to 100 because that's what  `id` spit out

but really there should be no need for this, there should be just 

`owner = "iopq"` or something similar
