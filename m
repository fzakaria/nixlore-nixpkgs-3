From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip did not check change in url
Date: Tue, 17 Apr 2018 00:13:56 +0000
Message-ID: <38984.c381789077@nixpkgs.nixlore.dev>
In-Reply-To: <38984@nixpkgs.nixlore.dev>
References: <38984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38984#issuecomment-381789077
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That actually makes sense. If the hash matches use what is in the cache regardless of the url. Would it make sense to set the name so other versions won't be downloaded?

I am running into a problem though. When I change the sha256 to b86b4e1b22f4b86fb012af9bdfc74dc70bd6a3138668c09aa7a9300ce342c1ed the file downloads but there is an error with the hash.

```
john@n1 ~/p/nixpkgs (visualvm) [1]> nix-build -A visualvm
these derivations will be built:
  /nix/store/dkmqxkg3502jajhrqaf53qgmdpdqhzwf-source.drv
  /nix/store/3qwb3giapgjx18pghwmkr2b5hlc4cwdr-visualvm-1.4.drv
building '/nix/store/dkmqxkg3502jajhrqaf53qgmdpdqhzwf-source.drv'...

trying https://github.com/visualvm/visualvm.src/releases/download/1.4/visualvm_14.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   138    0   138    0     0    166      0 --:--:-- --:--:-- --:--:--   165
100   605    0   605    0     0    611      0 --:--:-- --:--:-- --:--:--   611
100 14.8M  100 14.8M    0     0   417k      0  0:00:36  0:00:36 --:--:--  447k
unpacking source archive /tmp/nix-build-source.drv-0/visualvm_14.zip
fixed-output derivation produced path '/nix/store/gqb7x143qhw8y92dkw8vm4fnkplfxkpc-source' with sha256 hash '0qpkal3yc8c8di4dmdglq54a4m7hciqximn5n6hwx2zqnfwx909z' instead of the expected hash '1vf18bihqc59lydc0s462fixc2y79p3xz6xg2aq6zf7l48dlwsxq'
cannot build derivation '/nix/store/3qwb3giapgjx18pghwmkr2b5hlc4cwdr-visualvm-1.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3qwb3giapgjx18pghwmkr2b5hlc4cwdr-visualvm-1.4.drv' failed
```

Thanks for the help.
