From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make openvpn work with networkmanagerapplet
Date: Fri, 10 May 2013 23:07:38 +0000
Message-ID: <518.c17749073@nixpkgs.nixlore.dev>
In-Reply-To: <518@nixpkgs.nixlore.dev>
References: <518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518#issuecomment-17749073
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grepped the sources, and haven't found any references to LIBDIR outside of the build system. Also, the build system mentions rpath very often. You should try --prefix LD_LIBRARY_PATH : ${networkmanager_openvpn}/lib  instead of copying libs. Usually it works.
