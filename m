From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initial commit of Google's packetdrill
Date: Fri, 10 Mar 2017 19:32:00 +0000
Message-ID: <23679.c285762959@nixpkgs.nixlore.dev>
In-Reply-To: <23679@nixpkgs.nixlore.dev>
References: <23679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23679#issuecomment-285762959
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``sourceRoot = "gtests/net/packetdrill"`` wont work because it needs to start with the directory that unpackPhase made, packetdrill-githash-src

but that githash will change with every update, and the -src at the end can change due to how you fetch the source

using a * will catch whatever it is, and only one directory will contain gtests and match it
