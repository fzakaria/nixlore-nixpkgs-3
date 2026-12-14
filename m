From: "brambuijs" <brambuijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: fix automated login and config.d changes on switch
Date: Mon, 14 Dec 2026 10:05:35 +0000
Message-ID: <591723.r6328377677@nixpkgs.nixlore.dev>
In-Reply-To: <591723@nixpkgs.nixlore.dev>
References: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723#pullrequestreview-6328377677
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux: `nixosTests.netbird` passes with all four commits and fails at "switch starts a login enabled while the client runs" with only the test commit, as described.

One regression with commit 2: when the login is enabled while `setupKeyFile` does not exist yet (a secret deployed after the first switch), `switch-to-configuration` now starts the login unit, `LoadCredential` fails with `status=243/CREDENTIALS`, and the switch exits with 4. Before this PR the unit was not started and the switch returned 0. Reproduced in a VM with a specialisation that enables `login` with a missing `setupKeyFile`.

Suggestion, which makes that switch return 0 again and keeps `nixosTests.netbird` passing:

```nix
# the key may be deployed after the first boot; skip instead of
# failing (and failing `switch`) while it is not there yet
unitConfig.ConditionPathExists = client.login.setupKeyFile;
```

The login then still does not start by itself once the key appears; a `.path` unit on `setupKeyFile` could cover that, but that can be a follow-up.
