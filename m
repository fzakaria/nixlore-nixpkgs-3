From: "kosta" <kosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build zopfli on macos
Date: Wed, 29 Nov 2017 14:59:59 +0000
Message-ID: <32171.c347886225@nixpkgs.nixlore.dev>
In-Reply-To: <32171@nixpkgs.nixlore.dev>
References: <32171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32171#issuecomment-347886225
X-GitHub-Login: kosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this is awesome!

This works on macos, I'll adjust this to run only on macos and send a PR:

    postPatch = ''
        substituteInPlace Makefile --replace gcc cc --replace g++ c++ --replace -soname -install_name
      '';
