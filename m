From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.7.1 -> 0.8.0
Date: Sat, 23 Nov 2019 18:34:23 +0000
Message-ID: <73962.c557822010@nixpkgs.nixlore.dev>
In-Reply-To: <73962@nixpkgs.nixlore.dev>
References: <73962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73962#issuecomment-557822010
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly tried it, but crate2nix 0.6.0 struggles a little bit with this one and generates a few broken `target` attributes and also attempts to rename libpulse (`-l pulse::libpulse.so.0`) which causes further failures (at least for me). It's surely worthwhile to figure out the causes of these issues and improve crate2nix and eventually switch the build, but that would take more time.
