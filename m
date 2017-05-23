From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of "darwin.usr-include"
Date: Tue, 23 May 2017 02:39:15 +0000
Message-ID: <26010.c303274135@nixpkgs.nixlore.dev>
In-Reply-To: <26010@nixpkgs.nixlore.dev>
References: <26010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26010#issuecomment-303274135
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you find yourself needing to copy the CF headers into a folder called CoreFoundation, I assume nothing's passing in `-framework CoreFoundation`. The usual import/include pattern for frameworks is `#include <Corefoundation/Foo.h>` which translates behind the scenes to "look up CoreFoundation.framework, look for the `Headers` folder inside it, then look for `Foo.h` inside there.
