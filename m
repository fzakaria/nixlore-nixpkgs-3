From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptimed: No database
Date: Sat, 09 Mar 2019 19:14:35 +0000
Message-ID: <22437.c471213104@nixpkgs.nixlore.dev>
In-Reply-To: <22437@nixpkgs.nixlore.dev>
References: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437#issuecomment-471213104
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now it works, but in a roundabout way:

```
sudo -u uptimed /nix/store/0p9vwryvaqp0agfck3nv8babmxsnxgqi-uptimed-0.4.1/sbin/uprecords
```

The next steps are making the `/var/spool/uptimed` directory world-readable and bringing `uprecords` into user scope.
