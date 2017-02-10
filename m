From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ycmd: 2016-01-12 -> 2017-02-03
Date: Fri, 10 Feb 2017 06:09:08 +0000
Message-ID: <22490.c278865756@nixpkgs.nixlore.dev>
In-Reply-To: <22490@nixpkgs.nixlore.dev>
References: <22490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22490#issuecomment-278865756
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest commit I've switched to using the vendored python libs - YouCompleteMe expects that it can source those libs, and things get very tricky when trying to use our packaged libraries while trying not to break YCM's assumptions. We could probably patch YCM's source, but by using the vendored python libs, we make our packaged YouCompleteMe and ycmd work seamlessly together (see https://github.com/NixOS/nixpkgs/issues/22614 for the changes to the vim plugin).
