From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Thu, 05 Sep 2019 17:32:55 +0000
Message-ID: <68135.c528489365@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-528489365
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I see. At least in case of `ghq`, the package is incompatible with Go 1.13, due to a dependency on `xerrors`, which in turn is incompatible with Go 1.13
I opened an issue and PR upstream https://github.com/motemen/ghq/issues/192 https://github.com/motemen/ghq/pull/193
I assume we can mitigate most of the failures by just using the go 1.12 for the builds
