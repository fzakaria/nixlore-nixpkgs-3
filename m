From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: fix missing libatk-bridge-2.0.so.0
Date: Thu, 29 Nov 2018 14:43:59 +0000
Message-ID: <51060.c442858406@nixpkgs.nixlore.dev>
In-Reply-To: <51060@nixpkgs.nixlore.dev>
References: <51060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51060#issuecomment-442858406
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamilchm My opinion is that if in ~a week you don't have a definitive answer in there, this can be merged. Upstream is broken in various ways and we already repair it, if we have more libraries than required by the AppImage “spec”, the only thing we'll miss will be a somewhat bigger closure. I just ran `nix path-info -S $(nix-build --no-out-link . -A appimage-run`, it goes from 1596207888 ~= 1596M to 1597100768 ~= 1597M… no big deal.
