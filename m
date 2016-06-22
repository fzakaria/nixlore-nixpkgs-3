From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional binary caches for unusual flags
Date: Wed, 22 Jun 2016 17:44:21 +0000
Message-ID: <16190.c227821777@nixpkgs.nixlore.dev>
In-Reply-To: <16190@nixpkgs.nixlore.dev>
References: <16190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16190#issuecomment-227821777
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there already are too many ways to specify a custom package. One is using callPackage. Another way is to use hello.override. Many packages use the style with argument supportXxx, this way you can set your override top level in your config.nix to be supportXxx = true and automatically get customization. There is some here PR that discovers such arguments.
I hope it is possible to implement the module system for nixpkgs so that documentation of such options can be generated and discovered easier. It will probably need some additional function or system to define the scope of such supportXxx settings. I am happy with this system in NixOS and think it could work for nixpkgs. I am not using much custom packages here, mostly because it would require me to wait longer when upgrading packages. With additional binary caches this would maybe be different.
