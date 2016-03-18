From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement `systemd.services.<name>.createDirs`
Date: Fri, 18 Mar 2016 21:39:54 +0000
Message-ID: <2189.c198555137@nixpkgs.nixlore.dev>
In-Reply-To: <2189@nixpkgs.nixlore.dev>
References: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189#issuecomment-198555137
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably overcomplicating things. You can put any file you want into the store, trivially (look into `pkgs/build-support/trivial-builders`.
And for `etc` there exists `environment.etc`, although it should be used very sparingly and only if that crude program behaviour cannot be patched out.
