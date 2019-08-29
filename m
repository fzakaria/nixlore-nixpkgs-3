From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig-penultimate: disable by default
Date: Thu, 29 Aug 2019 19:54:22 +0000
Message-ID: <67529.c526336396@nixpkgs.nixlore.dev>
In-Reply-To: <67529@nixpkgs.nixlore.dev>
References: <67529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67529#issuecomment-526336396
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running with penultimate disabled for last week or so and did not encounter any issues. The current default is much worse for me as it lacks support for both emoji and math font classes.

I though we no longer patch freetype, as the main contention (ClearType hinting) was incorporated into upstream freetype when patents expired.

`fontconfig-penultimate.nix` offers exactly the same customization options as `fontconfig.nix`, so the only benefit that it could offer is assigning some font families to family classes. But lot of them have been added to upstream fontconfig in the meanwhile as well, in addition to a lot of new fonts that are not in penultimate (especially emoji). With this in mind, I am doubtful it is of any use at all.

If someone still wants it they can always enable it. But since vanilla fontconfig is perfectly usable, as evidenced by other distros running vanilla fontconfig, I say there is no place for penultimate to be enabled by default.
