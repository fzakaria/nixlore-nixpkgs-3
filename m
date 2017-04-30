From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectlibre: init at 1.6.2
Date: Sun, 30 Apr 2017 10:01:22 +0000
Message-ID: <24466.c298222990@nixpkgs.nixlore.dev>
In-Reply-To: <24466@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466#issuecomment-298222990
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are minor problems in `meta` (descript**i**on, `maintainers = [ maintainers.mogria ]`),

but the main problem I see is that it won't start unless you have some java binaries on $PATH:
```
$ ./result/bin/projectlibre 
Java auto-detection...
Checking java
    Error
Java not found or incorrect version.
Please install OpenJDK, Oracle JRE 1.6+ or set JAVA_HOME environment variable if it's already installed.
```
