From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Mon, 06 Mar 2017 15:03:32 +0000
Message-ID: <22098.c284420824@nixpkgs.nixlore.dev>
In-Reply-To: <22098@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#issuecomment-284420824
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benley great to hear! Thanks for reporting the bit about 'import Foundation', I can confirm that it doesn't work here either.  This appears to be a known issue upstream: https://bugs.swift.org/browse/SR-3794

One of the proposed workarounds there is to add -I$swift/lib/swift/clang/include, which fixes it for me:

```
$ swift -I /nix/store/pa0gkjxvzzyyq1rqld0b1klnbk0lg3zn-swift-3.1-2017-03-03/lib/swift/clang/include
```

(your hash might be different; I forget which tree I installed swift from)

Not sure if this is something they need to fix or if it would make sense to auto-add it with a wrapper or some source patching.
