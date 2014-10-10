From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: add support for recursive dependencies
Date: Fri, 10 Oct 2014 20:10:16 +0000
Message-ID: <4018.c58709601@nixpkgs.nixlore.dev>
In-Reply-To: <4018@nixpkgs.nixlore.dev>
References: <4018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4018#issuecomment-58709601
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same work shall be done for `peerDependencies` which is a list. For example `node-sass-middleware` has `node-sass` in `peerDependencies` and `node-sass` has `node-sass-middleware` in `deps`.

Then `node-sass` fails to build:

```
rmdir: failed to remove 'node_modules/node-sass': Directory not empty
```

This happens because node-sass has a dependency to node-sass itself -.-'
