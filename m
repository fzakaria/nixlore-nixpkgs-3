From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: fix unit-start script
Date: Sun, 17 Nov 2019 08:47:01 +0000
Message-ID: <73299.c554725306@nixpkgs.nixlore.dev>
In-Reply-To: <73299@nixpkgs.nixlore.dev>
References: <73299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73299#issuecomment-554725306
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error is in code trying to auto-detect available wifi interfaces
so you can temporarily work around the problem with
`networking.wireless.interfaces = [ "wlp3s0" ];` (until the PR lands)
