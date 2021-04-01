From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: remove build-time dependency to host perl
Date: Thu, 01 Apr 2021 10:22:24 +0000
Message-ID: <83446.c811811300@nixpkgs.nixlore.dev>
In-Reply-To: <83446@nixpkgs.nixlore.dev>
References: <83446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83446#issuecomment-811811300
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
What is fixed? Sure, the issue I mentioned is fixed. But that's not all of this PR for.

Currently in master, openssl still depends on build-time host-platform `perl`, but it is actually not used. The `c_rehash` is using `#!/usr/bin/env perl`. The related code is not necessary.
I'm building openssl for riscv64. It requires building riscv64 perl while not using it at all. This PR can get rid of it.
