From: "clord" <clord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go get breaks with "ld: framework not found CoreFoundation"
Date: Mon, 19 Apr 2021 22:37:18 +0000
Message-ID: <80177.c822834149@nixpkgs.nixlore.dev>
In-Reply-To: <80177@nixpkgs.nixlore.dev>
References: <80177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80177#issuecomment-822834149
X-GitHub-Login: clord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

his could be related to the changes made to macos dynamic loader, system libs are no longer present in the file system and can only be found with `dlopen`. solution would be to not `stat` before `dlopen`.

> New in macOS Big Sur 11.0.1, the system ships with a built-in dynamic linker cache of all system-provided libraries. As part of this change, copies of dynamic libraries are no longer present on the filesystem. Code that attempts to check for dynamic library presence by looking for a file at a path or enumerating a directory will fail. Instead, check for library presence by attempting to dlopen() the path, which will correctly check for the library in the cache. (62986286)
