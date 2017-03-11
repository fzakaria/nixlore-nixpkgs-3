From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renderdoc: init at version 0.34pre
Date: Sat, 11 Mar 2017 23:31:50 +0000
Message-ID: <23769.c285908761@nixpkgs.nixlore.dev>
In-Reply-To: <23769@nixpkgs.nixlore.dev>
References: <23769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23769#issuecomment-285908761
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion in #renderdoc it sounds like `${vulkan-loader}/lib` needs to go in the binary's rpath (in which case you'll have to be careful it doesn't get stripped as unused) or be added by the wrapper to `LD_LIBRARY_PATH`.
