From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to upgrade caddyserver?
Date: Mon, 09 Jul 2018 08:00:35 +0000
Message-ID: <43242.c403393711@nixpkgs.nixlore.dev>
In-Reply-To: <43242@nixpkgs.nixlore.dev>
References: <43242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43242#issuecomment-403393711
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. update the version in `/foo/nixpkgs/.../default.nix` and modify one or more characters in the sha256
2. run `nix-env -f /foo/nixpkgs -i package` or `nixos-rebuild -I nixpkgs=/foo/nixpkgs test`, depending on how you want to install this package
3. now it should complain about a sha256 mismatch and you just need to copy the new sha256 into `default.nix`
4. have fun
