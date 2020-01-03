From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script snippet "nix" failed
Date: Fri, 03 Jan 2020 20:57:02 +0000
Message-ID: <72372.c570695825@nixpkgs.nixlore.dev>
In-Reply-To: <72372@nixpkgs.nixlore.dev>
References: <72372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72372#issuecomment-570695825
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `${nix}/bin/nix ping-store --no-net` within the activation script should probably be changed over to:
`${nix}/bin/nix ping-store --no-net --store local`

that tells nix to just open `/nix` directly, rather then reaching out to a `nix-daemon` to get things done
