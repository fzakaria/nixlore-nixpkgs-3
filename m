From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc8: init at 8.1.0
Date: Wed, 02 May 2018 20:40:03 +0000
Message-ID: <39866.c386113500@nixpkgs.nixlore.dev>
In-Reply-To: <39866@nixpkgs.nixlore.dev>
References: <39866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39866#issuecomment-386113500
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How's the gcc7->gcc8 switch looking with regards to broken packages?

Not sure--and I won't be able to provide a good answer for this, someone would need to setup a new jobset on Hydra.  But that can be done in the follow-up PR that changes  the default?

I can confirm that with gcc8 as default we're at least able to build
* x86_64-linux: through cc-test-wrapper
* x86_64-musl: through test-wrapper
* x86_64 -> aarch64-musl:stdenv.cc (no self-tests patch!)
* x86_64 -> aarch64-glibc: errror building glibc itself D:

(I have tested very little beyond basics so far, so dunno re:package compatibility at all :))
