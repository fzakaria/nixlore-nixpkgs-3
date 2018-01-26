From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix: fix default postfix config
Date: Fri, 26 Jan 2018 13:14:45 +0000
Message-ID: <34060.c360781412@nixpkgs.nixlore.dev>
In-Reply-To: <34060@nixpkgs.nixlore.dev>
References: <34060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34060#issuecomment-360781412
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uwap Regarding your concern with merging default options: We made sure that we only set list options if another option in `services.postfix` is set. This effectively means that the user specifically wants the module to help out with the config, i.e. in your example `useSrs`.

If the old behaviour is used and the user sets `recipient_canonical_maps` the `useSrs` option doesn't work anymore because `"tcp:127.0.0.1:10001" ` would be removed.
