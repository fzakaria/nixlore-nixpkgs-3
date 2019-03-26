From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Tue, 26 Mar 2019 05:38:00 +0000
Message-ID: <58056.c476482693@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-476482693
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illegalprime I think the comment is misleading then — it is not a problem of detection (malloc(0) is NULL), it is a problem of drawing wrong inferences (the actual features needed by the code are there)..

@matthewbauer I think it is libc-dependent, not cross-compilation-dependent? And apparently for non-glibc libcs we have this functionality is never useful.
