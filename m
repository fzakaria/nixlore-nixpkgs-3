From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme module does not renew certificates obtained from the staging server
Date: Tue, 04 May 2021 18:58:45 +0000
Message-ID: <83800.c832170889@nixpkgs.nixlore.dev>
In-Reply-To: <83800@nixpkgs.nixlore.dev>
References: <83800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83800#issuecomment-832170889
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey so I think this is solved now. I did end up including the server option [in the hash](https://github.com/NixOS/nixpkgs/blob/4e55c8bc6703699a016093e9bf745bd713bcdfba/nixos/modules/security/acme.nix#L118) which is used to check for configuration changes that should trigger a full renewal, and I have tested it myself. I'll close this issue now but feel free to reopen it if you see it happening still.
