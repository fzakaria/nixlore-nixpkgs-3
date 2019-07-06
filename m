From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdata: 0.17.9 -> 0.17.10
Date: Sat, 06 Jul 2019 20:55:07 +0000
Message-ID: <64295.rc300842257@nixpkgs.nixlore.dev>
In-Reply-To: <64295.rc300831680@nixpkgs.nixlore.dev>
References: <64295@nixpkgs.nixlore.dev> <64295.rc300831680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64295#discussion_r300842257
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgdata/installed-tests-path.patch b/pkgs/development/libraries/libgdata/installed-tests-path.patch
> @@ -0,0 +1,94 @@
> [...]
> + # Define the install directories
> + gdata_prefix = get_option('prefix')
> +-gdata_datadir = get_option('datadir')
> +-gdata_libexecdir = get_option('libexecdir')
> +-gdata_includedir = get_option('includedir')
> ++gdata_datadir = gdata_prefix / get_option('datadir')
> ++gdata_libexecdir = gdata_prefix / get_option('libexecdir')
> ++gdata_includedir = gdata_prefix / get_option('includedir')

There's probably lots of other patches with the same name that do this.
I've actually been meaning to upstream several of them.
