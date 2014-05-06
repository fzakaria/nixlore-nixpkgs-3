From: "redbaron" <redbaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Proper separation between build and runtime outputs
Date: Tue, 06 May 2014 22:15:45 +0000
Message-ID: <2063.c42366919@nixpkgs.nixlore.dev>
In-Reply-To: <2063@nixpkgs.nixlore.dev>
References: <2063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2063#issuecomment-42366919
X-GitHub-Login: redbaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My new take on multiple outputs. Benefits from existing branch:
1. Doesn't depend on a build system. 
2. Let you specify file masks to "capture" to multiple outputs. Like files_bin = [ "/bin/*" "/lib/libexec/" ];
3.  handles rpath correctly
4. backward compatible with existing dependencies,so if this hook is used by "pkgname", then there is no need to respecify it as "pkgname.dev" in other backages buildinputs. In fact plaing pkgname ($out) is a dev dependency.
