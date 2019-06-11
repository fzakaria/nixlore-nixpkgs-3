From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.5.2 -> 1.0.0
Date: Tue, 11 Jun 2019 23:37:29 +0000
Message-ID: <62990.c501063277@nixpkgs.nixlore.dev>
In-Reply-To: <62990@nixpkgs.nixlore.dev>
References: <62990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62990#issuecomment-501063277
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be easier to expose a minimal set of options and merge the rest using `extraConfig` that is of type `types.attrs;`?

I did something similar in the mxisd module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/mxisd.nix

It works quite well. Whenever mxisd got an update I only changed my `extraConfig` instead of changing the module **and** my config.
