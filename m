From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: keep source files for IDE support
Date: Fri, 06 May 2016 16:37:13 +0000
Message-ID: <15155.c217492877@nixpkgs.nixlore.dev>
In-Reply-To: <15155@nixpkgs.nixlore.dev>
References: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155#issuecomment-217492877
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It goes beyond this PR but I think we need a unified way to generate profile.d files that work on the system level, user level and per profile. There should be a way for `$profile/etc/profile.d/jre.sh` to set the JAVA_HOME to `$profile/lib/openjdk` so that it's stable on a profile-level. So when the source is installed it will be available in the same path.
