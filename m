From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove Qt 5.3
Date: Sat, 19 Sep 2015 15:37:02 +0000
Message-ID: <9943.c141679981@nixpkgs.nixlore.dev>
In-Reply-To: <9943@nixpkgs.nixlore.dev>
References: <9943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9943#issuecomment-141679981
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can keep Qt 5.3 around, but I wouldn't say it's trivial: the last Hydra build took 3h20m.

It looks like the build problem with LinSSID is with the bundled QWT. However, we have QWT in Nixpkgs and it builds fine with Qt 5.4. This may simply be an issue of upstream not bumping their vendored dependencies. I wonder if we could build it with our QWT instead?
