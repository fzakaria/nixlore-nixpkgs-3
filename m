From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble rendering fonts in IntelliJ when using OpenJDK from nixpkgs
Date: Mon, 11 Sep 2017 13:49:17 +0000
Message-ID: <29151.c328534701@nixpkgs.nixlore.dev>
In-Reply-To: <29151@nixpkgs.nixlore.dev>
References: <29151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29151#issuecomment-328534701
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @NeQuissimus @obadz (sorry if I'm pinging the wrong guys) I tried a [different OpenJDK](https://www.azul.com/downloads/zulu/zulu-linux/) build than the one packaged with nix in the same environment, and it resolved the issue, further leading support to the idea that something in the OpenJDK build included in nixpkgs is causing the problem.

Steps to reproduce "fix": 

1. Download Zulu JDK .deb file linked above and install (e.g. in docker as root)
2. Make sure idea.sh (e.g. ` /nix/store/cdrsg5p3nv7ybp1xn50z61fyp76kyc2n-idea-ultimate-2017.2.2/idea-ultimate-2017.2.2/bin/idea.sh`) has `JDK` set to the new JDK correctly - I hacked idea.sh in the container to guarantee this, setting `JDK=/usr/lib/jvm/zulu-8-amd64`.
3. run `idea-ultimate` as the normal user from `nix-shell` as above. Run `ps -ga` from another terminal to verify the right `java` is being used.

I'll plan to move ahead with my work using this workaround for now, but will note the commit that describes this issue in the above repo is [2302d4cf0a7d78c46c891548467bf8e03c9956a7](https://github.com/CornellCAC/docker-nix-intellij/tree/2302d4cf0a7d78c46c891548467bf8e03c9956a7).
