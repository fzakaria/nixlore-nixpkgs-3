From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WiFi/Internet stops working without a disconnect (networkmanager)
Date: Tue, 23 Jul 2019 09:07:04 +0000
Message-ID: <65220.c514122902@nixpkgs.nixlore.dev>
In-Reply-To: <65220@nixpkgs.nixlore.dev>
References: <65220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65220#issuecomment-514122902
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks very much like an issue with the wifi driver or card. Some laptops have bad hardware shielding and it can be caused by the use of something else like a USB port or enabling the webcam.

I would look at the `lspci` output to figure out what wifi card is in the system. Then look at the card-specific details. Some cards have multiple drivers that you can try.
