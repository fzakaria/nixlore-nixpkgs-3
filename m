From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Fri, 10 Mar 2017 14:04:24 +0000
Message-ID: <23684.c285676605@nixpkgs.nixlore.dev>
In-Reply-To: <23684@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#issuecomment-285676605
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that cups will also move aside the configuration when stopped and the configuration is present. It makes this only semi useful. 

Do you think it would be a good that when declarative printers configuration is requested (non null), 
we replace the non declarative one on `preStart` so that the declarative configuration take precedence?
