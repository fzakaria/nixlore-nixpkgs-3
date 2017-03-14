From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text 3 failing to invoke gksu
Date: Tue, 14 Mar 2017 23:28:29 +0000
Message-ID: <23816.c286594091@nixpkgs.nixlore.dev>
In-Reply-To: <23816@nixpkgs.nixlore.dev>
References: <23816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23816#issuecomment-286594091
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries :)

Basically as a user you would expect all required the dependencies to be installed with sublime but it's not.

To get the su dependencies try to add the following to configuration.nix:
```nix
{
  environment.systemPackages = [ pkgs.su ];
  security.setuidprograms = ["su"];
}
```
