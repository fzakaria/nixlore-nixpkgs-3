From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotNET packages
Date: Thu, 28 May 2015 11:23:27 +0000
Message-ID: <7955.c106283551@nixpkgs.nixlore.dev>
In-Reply-To: <7955@nixpkgs.nixlore.dev>
References: <7955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7955#issuecomment-106283551
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@obadz feel free to try a `buildDotnotPackage`, setup hooks are easier to compose with other systems. In fact, cmake doesn't have a `buildCmakePackage` or such, because if you have a .net package that builds with cmake you are screwed.

But if you feel more comfortable, go for the `buildDotnotPackage`, it's ok. We do that for languages, until we find a package that use 2+ different languages.

Also please don't use straight names like "dlls" or "exes" in derivations, because it's so easy to name clash. Use something like `dllFiles` or `exeFiles`.

Another thing, I don't get why you need that attribute set. It's enough to specify `tools/*.exe` then use `basename .exe` in the shell. If someone needs something more flexible, she can just do it in the install phase by herself in a different way. Keep things simple and working in most cases.
