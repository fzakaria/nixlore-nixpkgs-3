From: "Sackbuoy" <Sackbuoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Tue, 07 Jan 2025 16:38:05 +0000
Message-ID: <75867.c2575753502@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-2575753502
X-GitHub-Login: Sackbuoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

January 2025, I was able to work around this with:
```
  programs.ssh.askPassword = pkgs.lib.mkForce "${pkgs.kdePackages.ksshaskpass.out}/bin/ksshaskpass";
```
