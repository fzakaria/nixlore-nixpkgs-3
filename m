From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unknown group plugdev" errors from pkgs.libu2f-host
Date: Wed, 25 Dec 2019 13:39:53 +0000
Message-ID: <76482.c568900811@nixpkgs.nixlore.dev>
In-Reply-To: <76482@nixpkgs.nixlore.dev>
References: <76482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76482#issuecomment-568900811
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 2 ways of fixing this:

a) just adding the `plugdev` group - this group is used in older Debian/Ubuntu distributions to indicate the device can be mounted using pmount

b) removing `GROUP="plugdev"` from udev files as `TAG+="uaccess"` should be enough
