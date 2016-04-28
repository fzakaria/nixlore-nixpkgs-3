From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KSycoca database breaks when XDG_DATA_DIRS is too large
Date: Thu, 28 Apr 2016 11:09:11 +0000
Message-ID: <15044.c215390735@nixpkgs.nixlore.dev>
In-Reply-To: <15044@nixpkgs.nixlore.dev>
References: <15044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15044#issuecomment-215390735
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is now committed in KService master.

There is a different cache created for each different XDG_DATA_DIRS value. See ksycoca.h:

> Since 5.15, the filename includes language and a sha1 of the directories in GenericDataLocation, i.e. the directories with the desktop files. This allows to have one database per setup, when using different install prefixes or when switching languages.

This is checked for each started program. If the hash of XDG_DATA_DIRS  combined with locale does not lead to a cache file, a new cache file is created.
