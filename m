From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 19:56:34 +0000
Message-ID: <22211.c341221625@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341221625
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you must resize the partition first, then use resize2fs after that. "parted" has a "resizepart" command that can be used. Perhaps ```parted /dev/sda resizepart 1 100%``` (untested!).
