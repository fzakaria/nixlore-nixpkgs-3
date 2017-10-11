From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: disable patch chromium-gn-bootstrap-r14 for version 62
Date: Wed, 11 Oct 2017 14:41:06 +0000
Message-ID: <29941.c335833667@nixpkgs.nixlore.dev>
In-Reply-To: <29941@nixpkgs.nixlore.dev>
References: <29941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29941#issuecomment-335833667
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're correct, that does work now for chromiumBeta without my commit. I'm not sure why a few weeks ago it was trying to apply that patch, but the logic works fine now. I'm closing this out. My mistake was assuming `versionRange` was up to the upper limit on the range, but looking at the code, it just calls versionOlder, so it shouldn't have tried to apply the patch to version 62.
