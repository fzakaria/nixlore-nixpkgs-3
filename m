From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Fri, 06 Jun 2014 07:53:42 +0000
Message-ID: <2837.c45311693@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45311693
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end this is the new interface, can I merge? :)

```
  system.unsafeOverrides = with pkgs; [
    ({ original = openssl;
       replacement = callPackage /path/to/openssl {
         fetchurl = fetchurlBoot;
         cryptodevHeaders = linuxPackages.cryptodev.override {
           fetchurl = fetchurlBoot;
           onlyHeaders = true;
         };
       };
    })
  ];
```
