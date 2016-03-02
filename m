From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Wed, 02 Mar 2016 02:28:19 +0000
Message-ID: <12847.c191021686@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-191021686
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed 3db27f5b, which I feel like is getting closer.  In particular I now have some evolution-ews stuff showing up in `/run/current-system`:

```
$ find /run/current-system/sw/share | grep evolution-ews | grep -v /locale/
/run/current-system/sw/share/appdata/evolution-ews.metainfo.xml

$ find /run/current-system/sw/lib/evolution | grep ews
/run/current-system/sw/lib/evolution/modules/module-ews-configuration.la
/run/current-system/sw/lib/evolution/modules/module-ews-configuration.so
```

... however, still no "exchange" in the account setup dropdown ... :(
