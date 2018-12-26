From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 2.3.2 -> 3.0
Date: Wed, 26 Dec 2018 06:07:48 +0000
Message-ID: <52835.c449910711@nixpkgs.nixlore.dev>
In-Reply-To: <52835@nixpkgs.nixlore.dev>
References: <52835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52835#issuecomment-449910711
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr You forgot to change the [`sha256`](https://github.com/NixOS/nixpkgs/blob/cd4d2388e3189dff37cd9d34a4d78c16b9bcaeff/pkgs/applications/audio/musescore/default.nix#L15).

This value can easily be retrieved by replacing it with a false hash like
```
0000000000000000000000000000000000000000000000000000
```
and then getting the correct hash from the output in your terminal when you build this.
