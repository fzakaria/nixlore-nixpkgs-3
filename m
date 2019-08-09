From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add 6.x version
Date: Fri, 09 Aug 2019 19:59:01 +0000
Message-ID: <66397.c520045129@nixpkgs.nixlore.dev>
In-Reply-To: <66397@nixpkgs.nixlore.dev>
References: <66397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66397#issuecomment-520045129
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm yeah I think upping the default version would be good, but need to check dependencies?

See 
*  https://electronjs.org/docs/tutorial/support#supported-versions

I think the oldest should be the current default. (needs no change)

> Re refactoring - maybe, but they're minimally different - newer versions depend on at-spi2-core, and I think some earlier versions are missing it (iirc, maybe I'm wrong though).. Having said that - is there a need to support old versions?

I believe we should keep
* 6.x
* 5.x
* 4.x

and drop 3.x. @manveru Does this sound correct?

And when we remove the `electron_3` attribute we should add a `throw` to `aliases.nix` like
```
electron_3 = throw "deprecated 2019-08-09: use the electron attribute for the currently supported version.";
