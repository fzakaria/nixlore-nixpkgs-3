From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-osd: init at 0.1.0
Date: Fri, 08 Jul 2016 09:14:49 +0000
Message-ID: <16792.c231313303@nixpkgs.nixlore.dev>
In-Reply-To: <16792@nixpkgs.nixlore.dev>
References: <16792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16792#issuecomment-231313303
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't make it work. Could you please explain? I've tried with:
``` nix
{
pidgin = callPackage <nixpkgs/pkgs/applications/networking/instant-messengers/pidgin> {
  openssl = openssl;
  gnutls = null;
  startupnotification = libstartup_notification;
  plugins = [ pidginosd ];
};
}
```
