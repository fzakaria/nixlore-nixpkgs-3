From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slic3r: 1.2.9 -> 1.3.0-dev
Date: Mon, 04 Sep 2017 01:28:03 +0000
Message-ID: <28958.c326846708@nixpkgs.nixlore.dev>
In-Reply-To: <28958@nixpkgs.nixlore.dev>
References: <28958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28958#issuecomment-326846708
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI build fails because of a dependency (Boost::Geometry::Utils) that cannot be built.  This actually seems to be the same error that I had to fix in the Slic3r package, but I don't know how to fix it for Boost::Geometry::Utils.

The problem is that the final linking step of the perl xs stuff is performed with "ld" instead of "g++" or "gcc". I fixed it in this PR for slic3r by manually exporting LD="g++", but it seems to be a general problem.

The symptom is a compilation error with "undefined reference to __dso_handle".

**Edit**: This has been addressed in c24820db93afe3dbffba2d9031c0c496029e363d
