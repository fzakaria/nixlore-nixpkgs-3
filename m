From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Thu, 25 May 2017 02:25:15 +0000
Message-ID: <26037.rc118406665@nixpkgs.nixlore.dev>
In-Reply-To: <26037.rc118373053@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.rc118373053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118406665
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -0,0 +1,130 @@
> +# These can be passed to nixpkgs as either the `localSystem` or

The the stdenv needs to be *cross*-bootstrapped is just an artifact of history. The platform description itself doesn't care about the provenence of the stdenv.

More practically :), I wanted to remove all mention of "cross" here as a friendly reminder that the `localSystem` and `crossSystem` syntax is now the same.
