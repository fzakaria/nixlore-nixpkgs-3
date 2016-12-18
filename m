From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 18 Dec 2016 21:56:55 +0000
Message-ID: <21268.c267849777@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-267849777
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deleted my comment.  In my pull request (#18386) I introduced targetCrossSystem and hostCrossSystem variables in the GCC recipe.  For a native compiler they are both null.  For a cross-compiler, targetCrossSystem will be equal to crossSystem.  For a cross-built native compiler, targetCrossSystem and hostCrossSystem will both be equal to crossSystem.  There is no support for other combinations yet.
