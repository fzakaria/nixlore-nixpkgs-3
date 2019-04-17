From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] replace deprecated usage of PermissionsStartOnly (part 1)
Date: Wed, 17 Apr 2019 20:19:01 +0000
Message-ID: <59389.c484245333@nixpkgs.nixlore.dev>
In-Reply-To: <59389@nixpkgs.nixlore.dev>
References: <59389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59389#issuecomment-484245333
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I did review the services, and they LGTM.

`systemd-tmpfiles` doesn't change permissions (except if explicitly requested), `StateDirectory=` etc. only do it in some cases:

> Except in case of ConfigurationDirectory=, the innermost specified directories will be owned
           by the user and group specified in User= and Group=. If the specified directories already
           exist and their owning user or group do not match the configured ones, all files and
           directories below the specified directories as well as the directories themselves will have
           their file ownership recursively changed to match what is configured. As an optimization, if
           the specified directories are already owned by the right user and group, files and
           directories below of them are left as-is, even if they do not match what is requested. The
           innermost specified directories will have their access mode adjusted to the what is
           specified in RuntimeDirectoryMode=, StateDirectoryMode=, CacheDirectoryMode=,
           LogsDirectoryMode= and ConfigurationDirectoryMode=.
