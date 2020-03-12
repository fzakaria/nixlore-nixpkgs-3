From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Thu, 12 Mar 2020 16:01:55 +0000
Message-ID: <82353.c598269471@nixpkgs.nixlore.dev>
In-Reply-To: <82353@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#issuecomment-598269471
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @aanderse is on the right track here. After discussing this with @Ma27, we found some edgy use cases we should look out for:

  1. Users who are currently overriding `nixpkgs.nextcloud` with a custom derivation or are overriding the existing one need a solution when the `nextcloud` attribute is removed and not used in the NixOS module anymore
      * They would otherwise silently receive our default in the NixOS module instead of their overridden package
      * Possible solutions if `nixpkgs.nextcloud` is to be removed:
        1. Define `nixpkgs.nextcloud` to throw an exception which would tell users overriding this derivation that it is was removed. In the NixOS module, check if `nixpkgs.nextcloud` evaluates. If it does, use it, else use our default logic.
        2. Remove `nixpkgs.nextcloud` and add an assertion in the module. If `nixpkgs.nextcloud` is defined but `services.nextcloud.package` isn't, an error is printed that tells the user to use `services.nextcloud.package` to override the Nextcloud package used in the module.
      * While the first solution would nicer because it's easier grasp what's going on without the module, it still encourages using `nixpkgs.nextcloud` to override the package while a better solution exists. In the implementation, we would have to resort to `tryEval` which would also catch other causes of evaluation errors, i.e. using `nixpkgs.nextcloud.overrideAttrs` would also be catched and thus the logic would silently assume that this user wants our default even though he has clearly used an override.
      * The latter solution explicitly tells all users who are using overrides and the NixOS module, that they should override the package via the new `services.nextcloud.package` option. We suggest to go this route.

  2. We should only ship Nextcloud releases that are supported by upstream in our stable releases and master. People who are not updating often (for whatever reason) might skip an intermediate version.
      * Choosing an intermediate Nextcloud release after a new NixOS release based on the `stateVersion` only works for one intermediate release reliably when users rarely upgrade.
      * We should mention in the documentation that users of the Nextcloud module are supposed to update their system to recent (channel) releases, i.e. every month, so every major version bump reaches them.

So to sum up, we would suggest do the following:

* Remove `nixpkgs.nextcloud` and introduce Nextcloud attributes for every supported major branch like `nextcloud18`
* Introduce `stateVersion` dependent default for `services.nextcloud.package`
* For case 1: Introduce an assertion as per solution b to inform all users overriding the package to use the module option instead.
* For case 2: Mention in the documentation that we backport major releases to stable channels and users are supposed to update regularly.
