From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mendeley 1.19.1 crash
Date: Wed, 08 May 2019 21:28:52 +0000
Message-ID: <43461.c490657645@nixpkgs.nixlore.dev>
In-Reply-To: <43461@nixpkgs.nixlore.dev>
References: <43461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43461#issuecomment-490657645
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's a solution for now @teto: use flatpak! add `services.flatpak.enable = true;` to 'configuration.nix', then:

```
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak update
flatpak install flathub com.elsevier.MendeleyDesktop
flatpak run com.elsevier.MendeleyDesktop
```
