From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do I configure Cassandra's data/log/etc directories?
Date: Tue, 10 Jul 2018 16:50:33 +0000
Message-ID: <43296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43296
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to run Cassandra on my NixOS computer after installing it with either `nix-env -i cassandra` or `nix-shell -p cassandra`. However, when I try to run `cassandra`, it states errors like the following:

```
ERROR 16:45:11 Has no permission to create directory /nix/store/jf03qrz58i7dmnkj0ajh1s1d86q61ws5-cassandra-3.0.9/bin/../data/data
```

This is happening because Cassandra's installation directory in `/nix/store` is immutable, and can not be written to. I receive a similar error message when Cassandra tries to write its logs. To configure Cassandra's storage and log directories to be located outside the Nix store, we need to modify configuration files inside the Nix store. However, these config files are also immutable given they have been installed to `/nix/store/{HASH}-cassandra-3.0.9/conf`.

Is it possible to use Cassandra after installing it with `nix-env` or `nix-shell`? Is there a way to configure it without requiring mutability in the Nix store? My hope is to be able to quickly start an ephemeral cassandra process in development so I can manually test things locally using `cqlsh` without much effort/headache.

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43296
