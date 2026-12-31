From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: packet
Date: Thu, 31 Dec 2026 09:32:47 +0000
Message-ID: <609753.c8250198631@nixpkgs.nixlore.dev>
In-Reply-To: <609753@nixpkgs.nixlore.dev>
References: <609753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609753#issuecomment-8250198631
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, packet 0.5.3 locks bluer 0.17.3, which fails to compile with Rust 1.100 because of the never type fallback change. Updating to 0.7.3, which locks bluer 0.17.4, fixes this. Opening a PR.
