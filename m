From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 19 Nov 2018 23:53:24 +0000
Message-ID: <48423.rc234825584@nixpkgs.nixlore.dev>
In-Reply-To: <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.patch.86db2f394cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r234825584
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -0,0 +1,93 @@
> [...]
> +      type = types.addCheck types.int (n: mod n 16 == 0);
> +      default = 1024; # 1GB; default from upstream beesd script
> +      description = ''
> +        Hash table size in MB; must be a multiple of 16.
> +
> +        A larger ratio of index size to storage size means smaller blocks of duplicate content are recognized.
> +
> +        If you have 1TB of data, a 4GB hash table (which is to say, a value of 4096) will permit 4KB extents (the smallest possible size) to be recognized, whereas a value of 1024 -- creating a 1GB hash table -- will recognize only aligned duplicate blocks of 16KB.

The formatting here should be fixed. Lines should be under 80 columns long, newlines don't result in linebreaks. If you want a linebreak:
```nix
''
  blablabla (there is no line break following this sentence)
  foobarbaz
  </para>
  <para>
  ^^ that just was a linebreak
''
```
