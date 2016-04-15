From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Fri, 15 Apr 2016 14:03:32 +0000
Message-ID: <11503.c210475266@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-210475266
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl Thanks to your example, I wrote the following which takes everything from melpa stable.

```
bigEmacs = with pkgs.emacs24PackagesNg; emacsWithPackages (with melpaStablePackages; [
ag # ; search using the 'ag' command (better grep)
ace-link # ; type o in help-mode to go to a link
... ]);
```
