From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-{web,desktop}: 1.5.10 -> 1.5.12
Date: Sat, 07 Mar 2020 15:47:46 +0000
Message-ID: <81849.c596101543@nixpkgs.nixlore.dev>
In-Reply-To: <81849@nixpkgs.nixlore.dev>
References: <81849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81849#issuecomment-596101543
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should remove `default_hs_url` from your configuration because it's deprecated:

From https://github.com/vector-im/riot-web/blob/develop/docs/config.md:
> Note: The URLs can also be individually specified as default_hs_url and default_is_url, however these are deprecated.

I don't think we should unset `default_server_config` because it's quite helpful for new users.
