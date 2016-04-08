From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input methods: use GTK3_IM_MODULE_FILE
Date: Fri, 08 Apr 2016 12:49:47 +0000
Message-ID: <14417.c207420326@nixpkgs.nixlore.dev>
In-Reply-To: <14417@nixpkgs.nixlore.dev>
References: <14417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207420326
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, the following three GTK+ versions must match:
- A. the version used to build the application
- B. the version used to build the input method (or other plugins)
- C. the version used at runtime

The `GTK3_IM_MODULE_FILE` approach fixes B system-wide, so A-B and B-C may be different.
The `gtkPlugins` approach fixes B and C system-wide, so A-B and A-C may be different.
The wrapping-all-GTK+-applications approach suggested by @lethalman on #2450 fixes none of them, so all versions match, but requires to wrap all existing and future GTK+ applications. To make matters worse, if a non-privilege user installs an input method, it will effective only for applications installed by that user but not for system packages.

This is an unsolved problem of Nix.
