From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Tue, 17 Dec 2019 04:57:08 +0000
Message-ID: <72365.c566380686@nixpkgs.nixlore.dev>
In-Reply-To: <72365@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#issuecomment-566380686
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an idea :bulb: on how to solve this "ensure*" in a fine way. Why not create a `__nix` table in database, given we already have root access there? Maybe even in separate `nix` schema, to not clutter `public`.

We can store there all the stuff managed by Nix - state version, list of databases to maintain, list of users to maintain, list of extensions to maintain (cc @kampka).

Then add a new option:
```
nixObjectRemoval = mkOption {
  type = types.enum [ "allow" "disallow" "ignore" ];
  default = "disallow";
  description = ''
    Remove objects in database (users, databases, extensions) if their corresponding NixOS options are removed.</para><para>
    When <literal>allow</literal> this is done automatically.</para><para>
    When <literal>disallow</literal>, halt rebuild and show objects which should be removed together with their deleting SQL.</para><para>
    When <literal>ignore</literal>, it will only create objects, never remove.
  '';
};
```
And then just implement all the state management by trying to match existing schemas to this internal database.

The only tricky part is migrating this database from time to time. At least for extensions we can remove the need for migration -- extensions installed directly in `nix` schema must be present/absent in all other schemas.
