From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add FIPS feature for openssl
Date: Fri, 09 Oct 2026 13:16:05 +0000
Message-ID: <571493.rc4230488817@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4227558499@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4227558499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4230488817
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009131605.Ioq_i55gQB4aA_jMPZyYsljrZdKJ8OB3BYh2HJsy9BM@z>

> diff --git a/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch b/pkgs/development/libraries/openssl/3.1/use-etc-ssl-certs.patch

the reason for the mass rebuild are two new attributes: installCheckPhase & installTargets. Is this worth making it conditional or is this acceptable to get into the next staging-next cycle?

`${if fips then "installCheckPhase " else null} = "........";`
