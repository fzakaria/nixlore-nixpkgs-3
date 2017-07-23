From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible strategy to resolve the neverending CoreFoundation purity woes on Darwin
Date: Sun, 23 Jul 2017 19:50:01 +0000
Message-ID: <24693.c317277317@nixpkgs.nixlore.dev>
In-Reply-To: <24693@nixpkgs.nixlore.dev>
References: <24693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24693#issuecomment-317277317
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another strategy I was thinking was with to exploit the cross compilation stuff so that build-time dependencies (normally executables to be *run*) might be `install_name_tool`'d or otherwise made impure, while run-time-dependencies (normally libraries) are kept pure.

Now, code gen for build time, runtime executable dependencies, etc etc complicate things. But extra conditions can get around all that.

Forgive me if this solves a non-problem, but this this or a variation would allow transitive library deps that ultimately need the impure one to not necessitate an impure build process.
