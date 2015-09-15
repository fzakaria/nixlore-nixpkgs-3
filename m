From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Tue, 15 Sep 2015 07:04:24 +0000
Message-ID: <9869.c140299953@nixpkgs.nixlore.dev>
In-Reply-To: <9869@nixpkgs.nixlore.dev>
References: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869#issuecomment-140299953
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The identical copies appear in the Travis build, also in nix-env / nix-instantiate. It seems `import ( xorg { inherit pixman; } )` did not produce a new attribute while `callPackages ( xorg { inherit pixman; } )` did. (Similarly squid has `squid35 = ...` and `latest = squid35`).
