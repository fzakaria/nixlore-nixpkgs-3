From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Mon, 07 Oct 2019 18:49:54 +0000
Message-ID: <63827.c539152577@nixpkgs.nixlore.dev>
In-Reply-To: <63827@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#issuecomment-539152577
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, just for clarity, the build fails because it needs static libraries, which isn't really something we should curate in nixpkgs unless it's for the `pkgsStatic` overlay. So I'd think disabling them in anyway would be the most idiomatic fix to the build. Although in this case it required an improvement upstream.
