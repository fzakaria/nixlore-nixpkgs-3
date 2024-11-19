From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub is not reproducible when export-subst is used
Date: Tue, 19 Nov 2024 20:19:50 +0000
Message-ID: <84312.c2486670062@nixpkgs.nixlore.dev>
In-Reply-To: <84312@nixpkgs.nixlore.dev>
References: <84312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84312#issuecomment-2486670062
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `fetchFromGitHub` via `fetchurl` we should probably try to detect the export-subst and error for user to switch to fetchgit. This should help in some cases, unless `.gitattributes` is configured to strip itself from the archive.
