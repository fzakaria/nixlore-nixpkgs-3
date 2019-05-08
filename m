From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subversion: drop 1.8 / 1.9.9 -> 1.9.10 / 1.11.1 -> 1.12.0
Date: Wed, 08 May 2019 23:57:16 +0000
Message-ID: <61134.c490693321@nixpkgs.nixlore.dev>
In-Reply-To: <61134@nixpkgs.nixlore.dev>
References: <61134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61134#issuecomment-490693321
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting a build error:

Same here, I think this was what the CPPFLAGS was fixing.  Regardless of the original purpose, restoring the `CPPFLAGS = [ "-P" ];` seems to fix building `subversionClient` here (as does disabling support for the python bindings).
