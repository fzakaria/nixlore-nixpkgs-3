From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent behavior from XDG
Date: Mon, 21 Mar 2016 10:07:04 +0000
Message-ID: <3033.c199209581@nixpkgs.nixlore.dev>
In-Reply-To: <3033@nixpkgs.nixlore.dev>
References: <3033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3033#issuecomment-199209581
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is hard, as the [XDG spec](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html) requires that caching apps decide re-scanning by timestamps:

> [...] any implementation that does caching is required to look at the mtime of the toplevel icon directories when doing a cache lookup, unless it already did so less than 5 seconds ago. This means that any icon editor or theme installation program need only to change the mtime of the the toplevel directory where it changed the theme to make sure that the new icons will eventually get used.
