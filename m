From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Wed, 01 Jun 2016 19:43:16 +0000
Message-ID: <15862.c223102834@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-223102834
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trishume I agree, the old configuration was very minimal. However, with such defaults it becomes a bit trickier to maintain backwards compatibility in the future. Like, we might want to add `server_names_hash_bucket_size 64;`, as that's something I've ran into quite early, but what if people already added this themselves using `httpConfig`? It can result in problems when upgrading NixOS systems.

Other distros do not have this problem, since you just take their initial configuration and keep using it. It'll never change.

We could play things safe and never change the configuration, but that won't help people using better defaults and prevents moving forward. The only way I can think of to make this reliable is adding tests. Maybe even include templated tests (functions that result in tests) or example tests so that server admins can implement their own tests to check whether all critical URLs actually work. Outside the scope of this PR though.
