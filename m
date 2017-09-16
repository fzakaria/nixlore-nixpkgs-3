From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "value is null while a string was expected" during `nixos-rebuild`
Date: Sat, 16 Sep 2017 19:14:10 +0000
Message-ID: <29466.c329989011@nixpkgs.nixlore.dev>
In-Reply-To: <29466@nixpkgs.nixlore.dev>
References: <29466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29466#issuecomment-329989011
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am guessing, looking at the content of the change, that the issue is that @qknight defaults the `createMailUser` option to `true`, but the values that it actually consults (`mailGroup` and `mailUser`) aren't initialized to anything?
