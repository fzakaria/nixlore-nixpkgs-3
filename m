From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-demos: init at 8.4.0
Date: Wed, 04 Mar 2020 08:06:16 +0000
Message-ID: <74310.r368569179@nixpkgs.nixlore.dev>
In-Reply-To: <74310@nixpkgs.nixlore.dev>
References: <74310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74310#pullrequestreview-368569179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it'd be better to add a flag `enableMesaDemos` to glxInfo and use 2 different `callPackage`s with this argument `= false;` and `= true;`. This is more maintainable in the sense of version updates, since you and @abbradar can both be maintainers of this package.
