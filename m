From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Wed, 25 Mar 2020 04:40:29 +0000
Message-ID: <30742.c603636533@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-603636533
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, `buildRustPackage` depends on `cargo vendor` to fetch the src dependencies into the build sandbox prior to compilation, so if `cargo` isn't able to vendor the project we're in trouble.  It looks like @ljli implemented some support for this in `cargo-vendor`, but it appears not to have been lifted-and-shifted over to `cargo vendor` :(
