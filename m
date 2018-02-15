From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 07:30:21 +0000
Message-ID: <34831.c365845875@nixpkgs.nixlore.dev>
In-Reply-To: <34831@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#issuecomment-365845875
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg - Okay, I believe that I've addressed all of your feedback - let me know if I missed anything.  During the process, I also noticed a bit of an impurity in the build - the build script sets [linker flags][lf] based on the current username and host name, so I've added a commit to override those to both be `nix`.

[lf]: https://github.com/syncthing/syncthing/blob/v0.14.44/build.go#L742-L743
