From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Sat, 09 Nov 2019 07:52:01 +0000
Message-ID: <27604.c552076252@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-552076252
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak I join the recommendation to use `passthru.tests` over `checkPhase` for tests we add in Nixpkgs without relying on the upstream tests. I think we also have some support for upstream's installed-tests.

@JohnAZoidberg the worst part is that even for LibreOffice NixOS VM tests are a bit of an overkill (VM setup takes longer than the test itself, starting LibreOffice and clicking on stuff and checking menus actually appear via OCR), but there we need to refactor the necessary functionality, such as launching display server and D-Bus.
