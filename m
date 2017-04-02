From: "trizinix" <trizinix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Sun, 02 Apr 2017 19:01:45 +0000
Message-ID: <21801.c291007071@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-291007071
X-GitHub-Login: trizinix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc This issue is blocked by jwilm/alacritty#234. Alacritty depends on a fork of glutin, as specified in Cargo.toml. Cargo tries to fetch the glutin dependency from github during build time, which fails in the sandbox. As a workaround we could download glutin before the build-phase and then modify Cargo.toml accordingly.
