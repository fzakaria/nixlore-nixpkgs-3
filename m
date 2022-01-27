From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Thu, 27 Jan 2022 22:15:09 +0000
Message-ID: <18530.c1023686876@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-1023686876
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a simpler solution here (I think): modify Nix to never include two outputs from different sources in the store. So if you have `foo-bin` in the store, and you ask for `foo-debug`, Nix either:
- gets `foo-debug` from the same substituter that it got `foo-bin` from (if this is a thing Nix knows); if we don't have this information, or if that substituter doesn't have `foo-debug`, we:
- look for another substituter with both `foo-bin` and `foo-debug`, and download that; and if no such substituter exists, then:
- build `foo` ourselves and put all the outputs into the store
