From: "washort" <washort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mysql on OSX 10.8
Date: Thu, 06 Dec 2012 16:25:03 +0000
Message-ID: <207.c11092287@nixpkgs.nixlore.dev>
In-Reply-To: <207@nixpkgs.nixlore.dev>
References: <207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207#issuecomment-11092287
X-GitHub-Login: washort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cmake file for MySQL mentions "/usr/bin/libtool" directly because it wants OSX libtool instead of GNU libtool, but that's already in the path in the build environment.

Also, it depends on perl for building some dtrace-related stuff. Should that be added conditionally based on OS?
