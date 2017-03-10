From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: splitString illogical behaviour
Date: Fri, 10 Mar 2017 19:53:40 +0000
Message-ID: <23681.c285768283@nixpkgs.nixlore.dev>
In-Reply-To: <23681@nixpkgs.nixlore.dev>
References: <23681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23681#issuecomment-285768283
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed in the comments, this function should not be used because of its bad performance.

It is unfortunate as the only alternative is hacky use of `builtins.match`, eg ` builtins.match "(:)?(([^:]*)(:))+" ":a:"`, but regexp support is limited (no non capturing group support for example).

It would really be nice to have more `builtins` functions for string manipulation. (related feature request https://github.com/NixOS/nix/issues/1062)
