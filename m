From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Wed, 21 Jun 2023 10:22:56 +0000
Message-ID: <3702.c1600581002@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1600581002
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm waiting for an "official solution" (something like `users.users.<name>.linger = <bool>;`). But in the meantime, I am using the following config:
```diff
+  # temporary hack until official lingering support is added to `users.users`
+  systemd.tmpfiles.rules = [
+    "f /var/lib/systemd/linger/pratham"
+  ];
+
```
Keeping it here for future NixOS newbies like me, but hopefully this has been resolved by then. Do check the `users.users` module on the stable NixOS before you use this!
