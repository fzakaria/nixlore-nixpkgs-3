From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.6.0 -> 2.7.0
Date: Fri, 28 Feb 2020 13:14:19 +0000
Message-ID: <81283.r366387102@nixpkgs.nixlore.dev>
In-Reply-To: <81283@nixpkgs.nixlore.dev>
References: <81283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81283#pullrequestreview-366387102
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nix-review is successful.

`nixos/tests/buildbot.nix` is failing both on master and in this PR.

Changelog:

```
Buildbot ``2.7.0`` ( ``2020-02-27`` )
=====================================

Bug fixes
---------

- Command `buildbot-worker create-worker` now supports ipv6 address for buildmaster connection.
- Fix crash in latent worker stopService() when the worker is insubstantiating (:issue:`4935`).
- Fix race condition between latent worker's stopService() and substantiate().
- :class:`GitHubAuth` is now using `Authorization` headers instead of `access_token` query parameter, as the latter was deprecated by Github. (:issue:`5188`)
- ``jQuery`` and ``$`` are available again as a global variable for UI plugins (:issue:`5161`).
- Latent workers will no longer wait for builds to finish when worker is reconfigured.
  The builds will still be retried on other workers and the operators will not need to potentially wait multiple hours for builds to finish.
- p4poller will no longer override Perforce login ticket handling behavior which fixes random crashes (:issue:`5042`).

Improved Documentation
----------------------

- The procedures of upgrading to Buildbot 1.x and 2.x have been clarified in separate documents.
- The layout of the specification of the REST API has been improved.
- Updated newsfragments README.txt to no longer refer to renamed class :py:class:`~buildbot.reporters.http.HttpStatusBase`
- The documentation now uses the read-the-docs theme which is more readable.

Features
--------

- A new www badges style was added: ``badgeio``
- :py:class:`~buildbot.reporters.http.HttpStatusPushBase` now allows you to skip unicode to bytes encoding while pushing data to server
- New ``buildbot-worker create-worker --delete-leftover-dirs`` option to automatically remove obsolete builder directories
```

Reviewed-by: lsix <lsix@users.noreply.github.com>
