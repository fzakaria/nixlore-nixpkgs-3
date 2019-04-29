From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: Add preferredAddressTypes option to apiserver
Date: Mon, 29 Apr 2019 15:57:16 +0000
Message-ID: <57523.c487637513@nixpkgs.nixlore.dev>
In-Reply-To: <57523@nixpkgs.nixlore.dev>
References: <57523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57523#issuecomment-487637513
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I would prefer to _get rid_ of all these NixOS options in favor of `*.extraOpts` -- we can add validations as needed in unexposed functions without increasing the number of options. There is some argument for retaining the options whose values we need to refer to from elsewhere in NixOS modules, but I don't think this is really the case here. I'm inclined to say that `extraOpts` should suffice in this case. any particular reason to prioritize this one specifically?
