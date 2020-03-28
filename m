From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysql.ensureUsers fails with No database selected
Date: Sat, 28 Mar 2020 00:20:47 +0000
Message-ID: <83549.c605365678@nixpkgs.nixlore.dev>
In-Reply-To: <83549@nixpkgs.nixlore.dev>
References: <83549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83549#issuecomment-605365678
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting the database name seems to fix that:

```
      ensureUsers = [
        { name = "ostrov-tucnaku"; ensurePermissions = { "\\`ostrov-tucnaku\\`.*" = "ALL PRIVILEGES"; }; }
      ];
```
