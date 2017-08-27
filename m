From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 18:28:06 +0000
Message-ID: <28600.c325215703@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325215703
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But note that `findInputs` really isn't a good function to reuse---it has a bunch of side effects, and if you use it with different vars than before, setup hooks will be run twice which they generally aren't made to be.

Furthermore in https://github.com/NixOS/nixpkgs/pull/26805 I make even more changes to it. Maybe I should rename it, and add an old-style pure `findInputs` as a utility function?
