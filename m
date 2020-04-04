From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Sat, 04 Apr 2020 13:03:26 +0000
Message-ID: <83769.c609025453@nixpkgs.nixlore.dev>
In-Reply-To: <83769@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#issuecomment-609025453
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made two more minor changes. efc9258c97355b4ea6e313c7ab9447d894dbcf34 adds a dokuwiki user that owns all the state directories and files.

07504a1 changes the behaviour of `usersFile` and `aclFile`. Since they might contain private information, the contents should not end up in the nix store. If the options are defined, those files are generated at the given paths if they don't already exist.

If `acl` is specified, the contents of it end up in the nix store, but I consider this to be a valid use-case and included a warning in the documentation.
