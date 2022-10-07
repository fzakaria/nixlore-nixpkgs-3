From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `javax.smartcardio` in zulu broken due to hardcoded libpcsclite.so path
Date: Fri, 07 Oct 2022 08:28:10 +0000
Message-ID: <46840.c1271284167@nixpkgs.nixlore.dev>
In-Reply-To: <46840@nixpkgs.nixlore.dev>
References: <46840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46840#issuecomment-1271284167
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround which works for my system, set the `sun.security.smartcardio.library` JVM argument in the default Java runtime arguments:

```nix
environment.sessionVariables = {
    _JAVA_OPTIONS = "-Dsun.security.smartcardio.library=${lib.getLib pkgs.pcsclite}/lib/libpcsclite.so";
};
```

Each time I run a java application, the JVM reports
```
Picked up _JAVA_OPTIONS: -Dsun.security.smartcardio.library=/nix/store/0cdj8mkp03sh1yw9bnkg1sircj99scvp-pcsclite-1.9.5/lib/libpcsclite.so
```
and the library is able to interface PCSC correctly.

See also: https://stackoverflow.com/questions/12376257/accessing-javax-smartcardio-from-linux-64-bits
