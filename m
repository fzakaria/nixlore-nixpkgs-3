From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Wed, 23 May 2018 13:16:44 +0000
Message-ID: <40585.c391342657@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-391342657
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it depended on an older version of glibc and so it was already in memory when libsystemd was loaded but ofc depending on a later glibc.

I don't understand your thought process. What do you mean by it already being in memory? Any new executable you create from updating the dependencies of your derivation will have a unique store path, and shouldn't try to load any unreferenced libraries. The RPATH and LD_LIBRARY_PATH should be unrelated to other versions of the same application.
