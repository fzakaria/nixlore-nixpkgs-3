From: "mm--" <mm--@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RMariaDB fails to build
Date: Fri, 01 Nov 2019 07:33:09 +0000
Message-ID: <62412.c548694891@nixpkgs.nixlore.dev>
In-Reply-To: <62412@nixpkgs.nixlore.dev>
References: <62412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62412#issuecomment-548694891
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue as well on `lib.version` "19.09.976.c75de8bc12c".
I wasn't able to build either `RMySQL` or `RMariaDB`. In the latter case, it looks like `RMariaDB` needs to have `patchShebangs configure` in its `preConfigure` stage. It also seemed to me that it wasn't getting the correct libraries passed to it.

You can fix it with an overlay like this:
```nix
self: super:
{
  rPackages = (super.rPackages or {}) // {
    RMariaDB = super.rPackages.RMariaDB.overrideDerivation (attrs: {
      nativeBuildInputs = [ self.mariadb.connector-c.dev ] ++ attrs.nativeBuildInputs;
      preConfigure = "patchShebangs configure";
    });
    RMySQL = super.rPackages.RMySQL.overrideDerivation (attrs: {
      nativeBuildInputs = [ self.mysql.connector-c.dev ] ++ attrs.nativeBuildInputs;
    });
  };
}
```
