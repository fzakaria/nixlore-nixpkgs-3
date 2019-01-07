From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd/wordpress: copy plugins and themes instead of symlinking
Date: Mon, 07 Jan 2019 16:27:10 +0000
Message-ID: <53399.c451992621@nixpkgs.nixlore.dev>
In-Reply-To: <53399@nixpkgs.nixlore.dev>
References: <53399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53399#issuecomment-451992621
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've considered that, but we've had this with two out of the twenty plugins now. We could go in hard headed here, but I'm afraid there will be *many, many* plugins that will need to be patched to account for symlinks.

Besides, all the installation instructions about (manually) installing plugins say the files need to be placed in the `/wp-content/plugins` folder. NixOS is going against those instructions by symlinking instead. It's difficult to demand of plugins to fix problems arising from the installation instructions not being followed correctly.
