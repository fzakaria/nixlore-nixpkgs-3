From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] New packages: Prometheus monitoring system
Date: Thu, 26 Feb 2015 09:06:55 +0000
Message-ID: <6408.c76144158@nixpkgs.nixlore.dev>
In-Reply-To: <6408@nixpkgs.nixlore.dev>
References: <6408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6408#issuecomment-76144158
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a problem in that the day people need some of the deps of prometheus, those will be duplicated. Libraries must go in go-packages.nix as much as possible to be reusable.
I can help with the buildGoPackage usage if you find any trouble. The only one I see is that of running protoc, but I guess that would be easily fixed with a postUnpack or such.
