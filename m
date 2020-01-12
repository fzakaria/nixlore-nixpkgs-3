From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocrmypdf: 9.2.0 -> 9.5.0
Date: Sun, 12 Jan 2020 23:13:24 +0000
Message-ID: <77494.c573468500@nixpkgs.nixlore.dev>
In-Reply-To: <77494@nixpkgs.nixlore.dev>
References: <77494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77494#issuecomment-573468500
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, apologies for not checking this myself :(.

Looking into it a bit, I'm not sure anything is broken/changed other than this error previously was only shown on Windows but now is shown elsewhere: https://github.com/jbarlow83/OCRmyPDF/commit/5b6ab1e003234f0dd8cb8552f319c5850ecd2d80 (particularly:  https://github.com/jbarlow83/OCRmyPDF/commit/5b6ab1e003234f0dd8cb8552f319c5850ecd2d80#diff-fa4c947e8b0794e9629141a00a65ec9dR50).

I'm not sure if this means we never had leptonica working, or if the check is misleading/broken (at least on NixOS, as packaged currently).

Unsure how to test this.  It seems to find it during the build, as it generates the cffi module for it?
