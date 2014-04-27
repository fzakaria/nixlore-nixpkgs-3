From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromiumWrapper creates two .desktop files (none with working icon)
Date: Sun, 27 Apr 2014 16:41:35 +0000
Message-ID: <2420.c41501538@nixpkgs.nixlore.dev>
In-Reply-To: <2420@nixpkgs.nixlore.dev>
References: <2420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2420#issuecomment-41501538
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig: Thanks! That fixes the issue(s). Now I see only one .desktop file and it points to an existing icon.

As a follow up: chromium and chromiumWrapper has slightly different .desktop file contents. Most importantly 'chromium' has in addition `MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp;x-scheme-handler/mailto;x-scheme-handler/webcal` [1]. It'd be nice if the .desktop file contents was synced. Even better: not duplicated at all, but generated from the same "source".

1: https://github.com/NixOS/nixpkgs/pull/1970#issuecomment-37763332
