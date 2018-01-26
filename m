From: "sangaline" <sangaline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add new dep on at_spi2_atk
Date: Fri, 26 Jan 2018 22:14:27 +0000
Message-ID: <33062.c360919113@nixpkgs.nixlore.dev>
In-Reply-To: <33062@nixpkgs.nixlore.dev>
References: <33062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33062#issuecomment-360919113
X-GitHub-Login: sangaline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `google-chrome-stable` is setting `LD_LIBRARY_PATH=/opt/google/chrome/lib` and using the `/opt/google/chrome/chrome` executable (which has been patched to use a relocated linker in `/opt/google/chrome/lib/`). If the Chromium binary that Puppeteer downloaded is being used then it won't know where to find these dependencies. You'll likely need to set `LD_LIBRARY_PATH` and use the `/opt/google/chrome/chrome` executable with Puppeteer in order to get it to work.
