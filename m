From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undocumented / impossible: override go modules
Date: Sat, 16 Jan 2021 23:06:11 +0000
Message-ID: <86349.c761694692@nixpkgs.nixlore.dev>
In-Reply-To: <86349@nixpkgs.nixlore.dev>
References: <86349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-761694692
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also stumbled on this when trying to override some go package which involved changing `vendorSha256` too.
So if I understood this correctly the problem with `overrideAttrs` is that it works just with a simple `mkDerivation`, but `buildGoModule` internally does more and calls `mkDerivation` also for the vendored dependencies?

Then I suppose in the same way as there is `overridePythonAttrs` there should be some `overrideGoAttrs`.
