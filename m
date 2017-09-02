From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-stdenv: fix default stdlib
Date: Sat, 02 Sep 2017 18:15:49 +0000
Message-ID: <28870.c326761182@nixpkgs.nixlore.dev>
In-Reply-To: <28870@nixpkgs.nixlore.dev>
References: <28870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28870#issuecomment-326761182
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my bad, I thought the export line used the salted variable. I see how it works now, but unfortunately I don't think this will work in the cross case, where that variable won't be inspected if the "host role" is not in use. For that reason we do need to stuff it directly into the salted var, but only if none of the activities input roll-based ones are defined.
