From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`symlinkJoin`:_=E2=80=9CNo_such_file_or_directory=E2=80=9D_?= =?utf-8?q?error_when_path_contains_spaces?=
Date: Mon, 21 Dec 2026 20:33:59 +0000
Message-ID: <596699.c7925730525@nixpkgs.nixlore.dev>
In-Reply-To: <596699@nixpkgs.nixlore.dev>
References: <596699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596699#issuecomment-7925730525
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasoning is that bash uses whitespace as a seperator for most operations, so without `structuredAttrs` it is impossible to support paths with spaces in them. sturcturedAttrs passed arguments as JSON (and bash arrays), so it can have arbitrary whitespace in it.
