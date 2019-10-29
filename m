From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Tue, 29 Oct 2019 07:07:46 +0000
Message-ID: <71860.c547286249@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-547286249
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change, only file is deleted the ./nix-support/propagated-build-inputs. Size reduced by 183 bytes.

```
dr-xr-xr-x 2 root root   3 янв  1  1970 .
dr-xr-xr-x 6 root root   6 янв  1  1970 ..
-r--r--r-- 9 root root 183 янв  1  1970 propagated-build-inputs
```

It seems that the propagated-buildinputs file indicates where to look for the necessary dependencies to build other packages. Is it worth it to delete? (sorry, bad english)
