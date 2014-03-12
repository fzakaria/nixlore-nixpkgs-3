From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GIO_EXTRA_MODULES option as a list of paths
Date: Wed, 12 Mar 2014 19:46:15 +0000
Message-ID: <1929.c37455045@nixpkgs.nixlore.dev>
In-Reply-To: <1929@nixpkgs.nixlore.dev>
References: <1929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1929#issuecomment-37455045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to just warn everyone that passing variables this way to **all** running programs can break things. I regularly fail to start apps because of gst or gvfs plugins. When these are built against a significantly different version of the base library, they typically just crash the application (upstream just doesn't count on the possibility of having two versions of the same library at once).
