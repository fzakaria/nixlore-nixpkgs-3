From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fixup various setuid/setgid permission problems, part 2
Date: Wed, 28 Jun 2017 21:56:38 +0000
Message-ID: <26939.c311803831@nixpkgs.nixlore.dev>
In-Reply-To: <26939@nixpkgs.nixlore.dev>
References: <26939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26939#issuecomment-311803831
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB thanks for the review and comments.  See #26600 for a bit of background, but basically for security reasons Nix no longer allows builders to set various permissions at any point during the build.  Previously builders could "pretend" to set things like `setsid` but those permissions were purged after the build exited.

These changes should not change permissions on the completed outputs.  The goal is to prevent security holes on builders that allow this behavior and un-break the build on hosts using newer Nix that disallows setting these permissions even temporarily.

Separately from working towards ensuring we're on the same page (above), is there something to be done to improve on these changes?
