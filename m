From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add libcxx to default LDFLAGS and CPPFLAGS on Darwin
Date: Wed, 07 Feb 2018 07:29:33 +0000
Message-ID: <34651.c363681061@nixpkgs.nixlore.dev>
In-Reply-To: <34651@nixpkgs.nixlore.dev>
References: <34651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34651#issuecomment-363681061
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think that would be worse. I'd try to stay away from these magic hidden variables as much as possible. If you run R's configure script with `./configure --help`, you'll see a whole lot of variables that can be passed at configure time to add search paths to appropriate places. That is the mechanism we should use, IMHO.
