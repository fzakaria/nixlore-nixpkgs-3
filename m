From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Wed, 01 Apr 2020 18:23:52 +0000
Message-ID: <83881.c607415300@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881#issuecomment-607415300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `environment.homeBinInPath = true` is a _highly_ surprising default, especially given that we strive for purity.

On the flip side, people trying nixos might find it highly surprising that it's not there. I think it's just a matter of perspective. For the purity argument, I agree that the NixOS system probably shouldn't have any knowledge of a given user's HOME directory.

I guess I don't feel strongly about this. Those that need `~/bin` on their path will probably do the correct steps to ensure it's there, while those don't use it will likely never know it's there.
