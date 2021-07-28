From: "joriatyBen" <joriatyBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass, gpg: decryption failed: No secret key
Date: Wed, 28 Jul 2021 09:43:19 +0000
Message-ID: <75551.c888168393@nixpkgs.nixlore.dev>
In-Reply-To: <75551@nixpkgs.nixlore.dev>
References: <75551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75551#issuecomment-888168393
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.gnupg.agent.enable = true;` fixed it for me after i removed 
` services.gpg-agent = {
    enable = true;
    defaultCacheTtl = 1800;
    enableSshSupport = true;
  };
`
from home-manager. but i moved on to another manager to prevent further heart attacks!
