From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override fontconfig
Date: Sun, 15 Jun 2014 06:46:24 +0000
Message-ID: <1827.c46108521@nixpkgs.nixlore.dev>
In-Reply-To: <1827@nixpkgs.nixlore.dev>
References: <1827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1827#issuecomment-46108521
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Unfortunately, *.d directories are not processed in parallel. Try `FC_DEBUG=65535 fc-list` or see `FcConfigParseAndLoadDir` @ `src/fcxml.c`
