From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xcode installation instructions don't work
Date: Fri, 06 May 2022 08:22:38 +0000
Message-ID: <80616.c1119374043@nixpkgs.nixlore.dev>
In-Reply-To: <80616@nixpkgs.nixlore.dev>
References: <80616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80616#issuecomment-1119374043
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One caveat about the overlay: in older versions of `nixpkgs` this just works, but in newer versions you need to also do `darwin.xcode = self.<my-preferred-version>`. I suspect something in `nixpkgs` has changed so that the `xcode` default, which is looked up using the current `crossSystem.xcodeVer`, is looked up before the overlays are applied...
