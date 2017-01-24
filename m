From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [RFC] Add lifecycle stages to nixpkgs
Date: Tue, 24 Jan 2017 14:25:09 +0000
Message-ID: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This morning, we chatted a bit in the IRC channel about how we could inform users that the channel that they are using is out of date. @grahamc offered to maintain 16.09 one more month after 17.03 is released, to provide some time for people to upgrade to the new stable release, before it becomes unsupported.

### Adding lifecycles to nixpkgs
The idea is that a `nix-channel` evolves over time:
```
unstable --> stable --> deprecated --> unsupported
```
It is branched of master, undergoes stabilization after which it will be maintained until `$NEXT_RELEASE_DATE`. Then it becomes deprecated for one month (whilst we still maintain it). After  `$NEXT_RELEASE_DATE + 1 month` it will be unsupported.

Once a channel becomes `deprecated`, users should be shown a warning telling them to upgrade, and inform them when the channel will become unsupported.

Once a channel is unsupported, evaluation should be prevented by an `builtins.abort`. The abort message should include pointers on how to get the latest version of that release working.

---

I understand that aborting is quite a heavy tool to use. I'm open to alternative suggestions. My main problem with `builtins.trace` is that it's quite hard to discover when you go for a cup of coffee and don't bother to scroll back up to the nix evaluation part.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22096
base-commit: e96a2f845080c68a4a3347f14c4d9700a1aafe52
