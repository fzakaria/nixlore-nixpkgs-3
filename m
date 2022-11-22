From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: naming and configuration of packages
Date: Tue, 22 Nov 2022 14:07:40 +0000
Message-ID: <31599.c1323733035@nixpkgs.nixlore.dev>
In-Reply-To: <31599@nixpkgs.nixlore.dev>
References: <31599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31599#issuecomment-1323733035
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wine-wayland` is conceptually another patch set on top of `unstable`, but unlike `staging`, it's consumed as an entire alternate source tree instead of as patches. If integrating it into the existing axes, I'd say it should be its own `release` value (although conceivably someone could want to implement `wine-wayland-staging` at some point, which would be the `wine-wayland` source tree plus the `staging` patches—but I guess that could be yet another `release` value?).
