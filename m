From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ring-gtk: cmake can't find libebook from evolution-data-server-3.20.5
Date: Sun, 14 Apr 2019 20:50:55 +0000
Message-ID: <22188.c483057256@nixpkgs.nixlore.dev>
In-Reply-To: <22188@nixpkgs.nixlore.dev>
References: <22188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22188#issuecomment-483057256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would add those dependencies to `propagatedBuildInputs` of `evolution-data-server` but since this packages has a lot of different libraries with different sets of dependencies this is would pollute the closures of depending packages.

Maybe we could add something like:

```nix
passthru.pcFiles = {
  "libedata-book-1.2".dependencies = […];
  …
} ;
```

And then use `evolution-data-server.pcFiles."libedata-book-1.2".dependencies` in your package dependencies.
