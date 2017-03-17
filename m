From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Fri, 17 Mar 2017 22:30:06 +0000
Message-ID: <23474.c287487158@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287487158
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't do anything about this on the Qt end except to disable all GTK support. Qt 5 detects GTK 3 at runtime for desktop integration; there is no build dependency. I can't add GTK as a dependency to every Qt program, so I can't set this in wrappers. Either I completely disable GTK integration in Qt, or you patch GTK to find its own dependencies. (Fair is fair: I've patched Qt several times for the same reason.)
