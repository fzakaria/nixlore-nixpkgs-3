From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/krb5: database_name needs to be configurable in order to add principals
Date: Sun, 17 Sep 2017 03:40:00 +0000
Message-ID: <29454.c330014520@nixpkgs.nixlore.dev>
In-Reply-To: <29454@nixpkgs.nixlore.dev>
References: <29454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29454#issuecomment-330014520
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it looks like I was getting confused because if you have `krb5.enable = true;` and `services.kerberos_server.enable = true;` you end up with both MIT and Heimdal Kerberos in `environment.systemPackages`.

For future humans, you want to read the Heimdal docs here: http://www.h5l.org/manual/HEAD/info/heimdal/Setting-up-a-realm.html#Setting-up-a-realm
