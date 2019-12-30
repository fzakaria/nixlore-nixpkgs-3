From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Clear Last-Modified if ETag is from store
Date: Mon, 30 Dec 2019 14:07:14 +0000
Message-ID: <76697.c569687912@nixpkgs.nixlore.dev>
In-Reply-To: <76697@nixpkgs.nixlore.dev>
References: <76697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76697#issuecomment-569687912
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand the issue completely.  In the test, we construct two directories, `/nix/store/aaaaaaaaaa-testdir` and `/nix/store/bbbbbbbbbb-testdir2`, each containing an `index.html` and a `test.js` file.  Then the following happens:

 1. We start nginx with `root /nix/store/aaaaaaaaaa-testdir`.
 2. Firefox requests `/test.js` and receives `Last-Modified: 1` and `ETag: aaaaaaaaaa`
 3. We change the nginx configuration to `root /nix/store/bbbbbbbbbb-testdir2`, which contains a `test.js` file with different content.
 4. Firefox requests `/test.js` and receives `Last-Modified: 1` and `ETag: bbbbbbbbbb`
 5. The `Last-Modified` header did not change, so firefox uses the cached version of `test.js`.  (Which is bad, since `test.js` now points to a different file.)

The PR then fixes this issue by removing the `Last-Modified` header, right?

However AFAICT this still doesn't fix caching completely: e.g. if `testdir` and `testdir2` were both created by the same derivation.  That is, we change the root from `/nix/store/cccccccccc-combined/testdir` to `/nix/store/cccccccccc-combined/testdir2`.  Then nginx would always respond with `ETag: cccccccccc` no matter whether we're in `testdir` or `testdir2` and firefox would still use the cached version.
