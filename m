From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD Radeon RX 5700XT "(EE) No devices detected"
Date: Fri, 06 Mar 2020 03:01:15 +0000
Message-ID: <80815.c595575287@nixpkgs.nixlore.dev>
In-Reply-To: <80815@nixpkgs.nixlore.dev>
References: <80815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80815#issuecomment-595575287
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego, have you tried setting `services.xserver.videoDrivers = []` yet? See if that loads a different driver, which could indicate some weird card detection problem. Another thing you can try is specifying the `vesa` driver and see if you get anything to display, in case it's a faulty card.

Another possibility, given your previous trouble with an nvidia card as well, is that the motherboard is at fault here.
