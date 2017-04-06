From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] Extensible submodules
Date: Thu, 06 Apr 2017 09:24:35 +0000
Message-ID: <24653.c292118141@nixpkgs.nixlore.dev>
In-Reply-To: <24653@nixpkgs.nixlore.dev>
References: <24653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24653#issuecomment-292118141
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp can probably provide better insight on this, but IIRC submodules by themselves are extensible, see how `fileSystems` are declared in mutiple modules for example.

The main problem is when, like in the provided example, one wants to extend a submodule that is inside multiple level of `listOf`/`attrsOf` submodules.

For the moment, I think that [replacing the concerned module](https://github.com/NixOS/nixpkgs/pull/22764) can be a "reasonable" approach for such cases.
