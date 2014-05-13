From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide `buildGoPackage` function with $GOPATH setuphook
Date: Tue, 13 May 2014 09:06:58 +0000
Message-ID: <1131.c42932724@nixpkgs.nixlore.dev>
In-Reply-To: <1131@nixpkgs.nixlore.dev>
References: <1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1131#issuecomment-42932724
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first one (`buildGoPackage (fetchgit { ... })`) means that `buildGoPackage` can never be extended with other function arguments.

Do Go packages always come from GitHub? Otherwise it's better to stick to the regular:

```
buildGoPackage {
  src = fetchgit { ... };
  ... other arguments ...
}
```

BTW, note that we now have a `fetchFromGitHub` function, which is preferable over `fetchgit` because it doesn't pull in Git as a dependency and is probably faster.
