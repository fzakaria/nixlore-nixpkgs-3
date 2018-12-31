From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI improvments
Date: Mon, 31 Dec 2018 01:45:56 +0000
Message-ID: <53096.c450600363@nixpkgs.nixlore.dev>
In-Reply-To: <53096@nixpkgs.nixlore.dev>
References: <53096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53096#issuecomment-450600363
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #53065 you can cross compile raspberry pi images. That can get you at least a minimal image that will run on your raspberry pi.

It runs without issue right now. If you enable ssh and wlan for it, this should allow a headless install. There could be some issues if you lose openssh access at some point during installation, though. It also won't work if your raspberry pi doesn't have a built in wifi driver. You can use the dwc2 module to connect to the running raspberry pi over USB. I wasn't able to get this to work with NixOS though.
