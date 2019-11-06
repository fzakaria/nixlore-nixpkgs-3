From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd service mysteriously starting after NixOS 19.03 -> 19.09 update
Date: Wed, 06 Nov 2019 17:50:43 +0000
Message-ID: <72416.c550424873@nixpkgs.nixlore.dev>
In-Reply-To: <72416@nixpkgs.nixlore.dev>
References: <72416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72416#issuecomment-550424873
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov Good eye. dcc4078492574089a92fef38db8cda527b375e0f has the issue why dcc4078492574089a92fef38db8cda527b375e0f^ does not. Probably the issue is the use of `//` instead of `mkMerge`. cc @worldofpeace.

**Edit:** Indeed it evaluates to `{ _type = "if"; condition = `; content = `; useDHCP = false; wireless = `; }` so the first tow attrsets are lost.
