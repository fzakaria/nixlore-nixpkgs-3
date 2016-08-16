From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If you call wrapProgram twice on the same program, it breaks
Date: Tue, 16 Aug 2016 19:30:18 +0000
Message-ID: <11586.c240211760@nixpkgs.nixlore.dev>
In-Reply-To: <11586@nixpkgs.nixlore.dev>
References: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586#issuecomment-240211760
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapProgram` is indeed not idempotent (since only one level of wrapping will ever be created). Would be nice to have it patched, or at least for the build to fail if there is already a wrapper.
