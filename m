From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wine: re-enable winewow
Date: Thu, 18 Aug 2016 23:59:51 +0000
Message-ID: <17783.c240892413@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783#issuecomment-240892413
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building my system with `wine32` instead of `wineWow` removes about `900M` from my system. Around `400M` of that are due to the wine package itself, so the impact on the system in terms of added dependencies is `500M` on my pretty comprehensive (`16G`) system. The impact for more minimal systems will likely be higher, since less of those dependencies will be shared.

I'm not sure if a minimum `900M` closure-size impact is acceptable for making `wineWow` default.
@edolstra ?
