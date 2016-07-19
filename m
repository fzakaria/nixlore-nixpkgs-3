From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uzbl: Fix wrong python site-package path
Date: Tue, 19 Jul 2016 12:49:24 +0000
Message-ID: <16740.c233621704@nixpkgs.nixlore.dev>
In-Reply-To: <16740@nixpkgs.nixlore.dev>
References: <16740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16740#issuecomment-233621704
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just having a closer look at this package, and there's more wrong with it. The expression mixes python 2 and 3. Python packages are added as buildInputs, which is wrong, since it will need pygtk during runtime.
