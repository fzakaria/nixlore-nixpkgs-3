From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolock: init at 0.14.1
Date: Tue, 01 Oct 2019 23:13:05 +0000
Message-ID: <70167.c537269392@nixpkgs.nixlore.dev>
In-Reply-To: <70167@nixpkgs.nixlore.dev>
References: <70167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70167#issuecomment-537269392
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if they should be removed, you can always do:
```
  # remove example sample executables
  postInstall = ''
    rm $out/bin/plugin*
  '';
```
```
$ ls -l ./result/bin/
.r-xr-xr-x 2.7M root 31 Dec  1969 protolock
```
