From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Wed, 19 Jun 2013 20:29:17 +0000
Message-ID: <649.c19712549@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19712549
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, the way files are moved from $out to $drivers in mesa postInstall is error prone. the file
lib/pkgconfig/gbm.pc should also be moved and patched and there are probably other issues, but 
this is one of the reason weston previously failed to build (and not an easy one to detect).
