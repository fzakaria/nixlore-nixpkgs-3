From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pump.io service: remove
Date: Fri, 16 Sep 2016 11:00:04 +0000
Message-ID: <18615.c247573742@nixpkgs.nixlore.dev>
In-Reply-To: <18615@nixpkgs.nixlore.dev>
References: <18615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18615#issuecomment-247573742
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm +0 on this because I don't feel competent in NodeJS/pump.io but generally it seems wrong to remove a package because of those reasons (as I understand them, which may be wrong!):
- We don't know exact number of users of this package;
- It still works if updated and this is done trivially;
- The only problem is that new tooling generates a very verbose package.

The last point is unfortunate but why should end-user who needs this package care about this kind of bloat? We can leave this package and instead work on improving node2nix's output so that verbosity won't be a point for not including a package to nixpkgs. If it needs non-trivial maintenance work that's of course another matter, but it's only adding a line to a JSON file IIUC...
