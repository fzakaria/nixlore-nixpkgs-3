From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 07 Aug 2017 20:28:06 +0000
Message-ID: <27672.c320771500@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-320771500
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's unfortunate. It's because in the case that no "role" is defined, none of those variables get set. We should come up with some sane defaults for that case (all empty would probably be backwards compatible).

@globin With the LLVM test failure you found, it's possible the environment has been cleaned somehow, leading to the roles being undefined.
