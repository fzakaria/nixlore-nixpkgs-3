From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On Darwin, build-use-chroot = true broken
Date: Thu, 29 Oct 2015 08:15:06 +0000
Message-ID: <10663.c152108876@nixpkgs.nixlore.dev>
In-Reply-To: <10663@nixpkgs.nixlore.dev>
References: <10663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10663#issuecomment-152108876
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might try installing Nix itself from HEAD, which should be version `1.11pre1234_abcdef`

```
git clone https://github.com/NixOS/nix
cd nix
nix-env -f release.nix -iA build.x86_64-darwin --option build-use-chroot false
```
