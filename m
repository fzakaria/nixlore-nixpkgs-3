From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some of the default fonts are nonfree, and not marked as such
Date: Sun, 07 Aug 2016 19:03:27 +0000
Message-ID: <17571.c238101502@nixpkgs.nixlore.dev>
In-Reply-To: <17571@nixpkgs.nixlore.dev>
References: <17571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17571#issuecomment-238101502
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Do we need replacement fallback fonts? If so, the Liberation fonts are 4.1 MiB, the DejaVu fonts are 10.2 MiB, the GNU FreeFont collection is 10.8 MiB, and the Noto fonts are 27.1 MiB. The locale-specific fonts can be excluded from the Noto fonts to reduce them to 2.8 MiB.

My recommendation would be to replace fontbhttf as a default fallback family by the DejaVu fonts, as they are standard default fonts in many Linux distributions and have good Unicode coverage. If size is a very important consideration, however, then we should go with the Liberation fonts, which are also high quality fonts. The DejaVu fonts, the Liberation fonts, and the GNU FreeFont collection are already installed by default on NixOS, though not on other platforms.
