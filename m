From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: build broken
Date: Fri, 02 Jun 2017 06:17:26 +0000
Message-ID: <26160.c305699662@nixpkgs.nixlore.dev>
In-Reply-To: <26160@nixpkgs.nixlore.dev>
References: <26160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26160#issuecomment-305699662
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to modify the CMakeLists.txt:
`find_package(Qt5 REQUIRED COMPONENTS Core DBus Widgets Script Svg Quick )` to
`find_package(Qt5 REQUIRED COMPONENTS Core DBus Widgets Script Svg Quick Concurrent)`

We should send a patch upstream. This must be a required change since QT5.8.
