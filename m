From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter: Fix default value of $DISPLAY
Date: Wed, 19 Apr 2017 16:12:16 +0000
Message-ID: <24601.c295327346@nixpkgs.nixlore.dev>
In-Reply-To: <24601@nixpkgs.nixlore.dev>
References: <24601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24601#issuecomment-295327346
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

User services that rely on graphical.target are fundamentally broken, the dependency makes no sense. If it worked properly, DISPLAY would be set at the time the service is activated.
