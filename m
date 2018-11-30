From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: backport parallel-make on macOS?
Date: Fri, 30 Nov 2018 18:57:25 +0000
Message-ID: <51251.c443303883@nixpkgs.nixlore.dev>
In-Reply-To: <51251@nixpkgs.nixlore.dev>
References: <51251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51251#issuecomment-443303883
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not count on the fix being backported to 18.09. It depends on what we end up agreeing on. We may have to expose utimensat which is only available on macOS 10.13, breaking support for previous versions. That should probably just go to unstable. Just disabling parallel building in the latest release sounds like the safest idea to me.
