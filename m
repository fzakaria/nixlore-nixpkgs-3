From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `isStorePath` tests
Date: Tue, 30 May 2017 17:34:49 +0000
Message-ID: <26223.rc119165543@nixpkgs.nixlore.dev>
In-Reply-To: <26223.rc119112730@nixpkgs.nixlore.dev>
References: <26223@nixpkgs.nixlore.dev> <26223.rc119112730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26223#discussion_r119165543
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -88,6 +87,35 @@ runTests {
> [...]
> +  testIsStorePath =  {
> +    expr =
> +      let goodPath =
> +            "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11";
> +      in {
> +        storePath = isStorePath goodPath;
> +        storePathAppendix = isStorePath
> +          "${goodPath}/bin/python";

I wonder. We could change the semantics of the function. @edolstra would that make sense?
In any case, it’s nice that this test case documents the current semantics.
