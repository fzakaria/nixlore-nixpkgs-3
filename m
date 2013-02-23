From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Sat, 23 Feb 2013 08:14:30 +0000
Message-ID: <310.c13986894@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-13986894
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever you're tired of copy pasting and creating new files for simple version bumps, eg when you want to try whether a new version fixes issues etc. All advantages of code sharing apply, also all disadvantages. If you later want to change a maintainer for one version, then it may be best to start with two files. But usually nobody cares, things just get fixed.

It may be easier to maintain if you need dev versions. Eg some time Ago I needed bleeding edge gimp.
It looks like this: http://mawercer.de/tmp/gimp-git.patch. If you look at this patch you'll notice that I kept 2.6, 2.8 and git version working, all of them picking different gegl, babl versions. I don't say its the nicest way to maintain it, but it works reasonable well. The big issue is that you do not always know what will change in the future, being able to override the version is a quick way to try what works fast. That's all about it.
