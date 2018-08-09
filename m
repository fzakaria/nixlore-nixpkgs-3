From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Thu, 09 Aug 2018 01:55:22 +0000
Message-ID: <44698.c411611978@nixpkgs.nixlore.dev>
In-Reply-To: <44698@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#issuecomment-411611978
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens That Darwin failure is due to missing `AVFoundation`, which appears to be a [recently added dependency](https://github.com/keybase/client/commits/0c1965ffe58a6674c58affd08baea0ac6417b7fa/go/chat/attachments/preview_darwin.go). If you add it conditionally (similarly to [how is done for qtox](https://github.com/NixOS/nixpkgs/blob/c70dee9b860efee9c428d9dff8e57e94c3e44253/pkgs/applications/networking/instant-messengers/qtox/default.nix#L29)), it should build.
