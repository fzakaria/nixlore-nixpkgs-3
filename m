From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sysstat FTBFS on linux (non-nixos) hosts
Date: Thu, 09 Oct 2014 15:53:02 +0000
Message-ID: <4441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4441
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to deploy from the Debian host due to this error:

```
...
elif [ -d /etc ]; then \
   install -m 755 sysstat /etc/rc.sysstat; \
   if [ -x /no-such-program ]; then \
      cd /etc && /no-such-program --add sysstat; \
   else \
      [ -d /etc/rc2.d ] || mkdir -p /etc/rc2.d; \
      [ -d /etc/rc3.d ] || mkdir -p /etc/rc3.d; \
      [ -d /etc/rc5.d ] || mkdir -p /etc/rc5.d; \
      cd /etc/rc2.d && ln -s -f ../rc.sysstat S01sysstat; \
      cd /etc/rc3.d && ln -s -f ../rc.sysstat S01sysstat; \
      cd /etc/rc5.d && ln -s -f ../rc.sysstat S01sysstat; \
   fi \
fi
if [ -x /bin/systemctl ]; then \
    /bin/systemctl enable sysstat.service; \
fi
Failed to issue method call: Access denied
make: *** [install_all] Error 1
builder for ‘/nix/store/k7iwwiiy3qq2prqvqqdfc5r96nxigcap-sysstat-11.0.1.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4441
