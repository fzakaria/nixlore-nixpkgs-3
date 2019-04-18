From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No manpage for weechat
Date: Thu, 18 Apr 2019 06:33:21 +0000
Message-ID: <59300.c484374421@nixpkgs.nixlore.dev>
In-Reply-To: <59300@nixpkgs.nixlore.dev>
References: <59300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59300#issuecomment-484374421
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure yet how to add the output to buildEnv (I assume we want segregated outputs here as well)

This is a good one.  Currently, `buildEnv` links them in the same output `out` when using `extraOutputsToInstall`. I suppose that makes sense when installing an environment, but for wrappers not so much.

Note one could add the outputs to the `passthru` of the wrapper derivation.
