From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 6.7.1 -> 6.7.3
Date: Tue, 05 Mar 2019 18:51:30 +0000
Message-ID: <55585.c469811950@nixpkgs.nixlore.dev>
In-Reply-To: <55585@nixpkgs.nixlore.dev>
References: <55585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55585#issuecomment-469811950
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be merged into current release-18.09 branch? The current package fails to build:

```
$> nix run nixpkgs.postman -c postman
builder for '/nix/store/jk473l1g24xyyx9p4v3ayb1wsx9c80mx-postman-6.2.5.tar.gz.drv' failed with exit code 1; last 7 log lines:
  
  trying https://dl.pstmn.io/download/version/6.2.5/linux64
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download postman-6.2.5.tar.gz from any mirror
cannot build derivation '/nix/store/x9psvj3abxnfyw8zimffby7yibsp7hng-postman-6.2.5.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/x9psvj3abxnfyw8zimffby7yibsp7hng-postman-6.2.5.drv' failed
```
