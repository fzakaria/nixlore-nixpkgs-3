From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: Populate LD_LIBRARY_PATH to load shared libraries
Date: Wed, 12 Oct 2016 18:30:52 +0000
Message-ID: <19493.c253298089@nixpkgs.nixlore.dev>
In-Reply-To: <19493@nixpkgs.nixlore.dev>
References: <19493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19493#issuecomment-253298089
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this makes having `guile` as a dependency potentially very invasive, since suddenly you end up with every `lib` directory in every dependency in `LD_LIBRARY_PATH`. That can cause problems if there are any collisions between RPATH entries and `LD_LIBRARY_PATH`...

Maybe you can ask the Guile people (e.g. civodul) what they recommend (or look at what Guix does).
