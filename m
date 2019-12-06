From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polkit prompt shows multiple users
Date: Fri, 06 Dec 2019 15:43:41 +0000
Message-ID: <75075.c562623845@nixpkgs.nixlore.dev>
In-Reply-To: <75075@nixpkgs.nixlore.dev>
References: <75075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75075#issuecomment-562623845
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are the patches used in ubuntu and also debian

Right, most notably https://git.launchpad.net/ubuntu/+source/policykit-1/tree/debian/patches/05_revert-admin-identities-unix-group-wheel.patch?id=e82a9d8125f9d70cea47044d2fb4637ff6305725

which does

```diff
-AdminIdentities=unix-group:wheel
+AdminIdentities=unix-user:0
```

saying

> On Red Hat derivatives, every member of group 'wheel' is necessarily privileged. On Debian derivatives, there is no wheel group, and gid 0 (root) is not used in this way. Change the default rule to consider uid 0 to be privileged, instead.

> My recommendation is we just use the default way it is in polkit.

Seems reasonable to me as well
