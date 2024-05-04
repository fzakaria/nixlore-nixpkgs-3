From: "jheidbrink" <jheidbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Sat, 04 May 2024 08:20:25 +0000
Message-ID: <18279.c2094075849@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-2094075849
X-GitHub-Login: jheidbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that instead of changing the symlink, I could have used `nix-env rollback`, and instead of removing the broken profile I could have used `nix-env --delete-generations`. That's probably safer than to fiddle directly with the files.
