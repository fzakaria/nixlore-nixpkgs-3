From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certificates do not work inside Docker image inside nix-shell
Date: Mon, 29 Oct 2018 22:20:52 +0000
Message-ID: <48211.c434102565@nixpkgs.nixlore.dev>
In-Reply-To: <48211@nixpkgs.nixlore.dev>
References: <48211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48211#issuecomment-434102565
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All nix-docker images [set environment variables which point to cacert](https://github.com/LnL7/nix-docker/blob/8dcfb3aff1f87cdafeecb0d27964b27c3fb8b1d2/default.nix#L70-L71).  The use of `--pure` in your shebang means those won't be present in the script's environment.  As you've found, you can specify cacert as a dependency of the script, or instead use nix-shell's `--keep` option.

```
$ docker run --rm lnl7/nix:2.1.2 env | grep ca-bundle
GIT_SSL_CAINFO=/nix/store/s1laimmr39q6vkqd7d001g65f1ghfqa9-nss-cacert-3.38/etc/ssl/certs/ca-bundle.crt
SSL_CERT_FILE=/nix/store/s1laimmr39q6vkqd7d001g65f1ghfqa9-nss-cacert-3.38/etc/ssl/certs/ca-bundle.crt
```
```
$ docker run --rm lnl7/nix:2.1.2 nix-shell -p wget --pure --command env | grep ca-bundle
these paths will be fetched (58.43 MiB download, 367.76 MiB unpacked):
# ...
```
```
$ docker run --rm lnl7/nix:2.1.2 nix-shell -p wget --pure --keep SSL_CERT_FILE --command env | grep ca-bundle
these paths will be fetched (58.43 MiB download, 367.76 MiB unpacked):
# ...
SSL_CERT_FILE=/nix/store/s1laimmr39q6vkqd7d001g65f1ghfqa9-nss-cacert-3.38/etc/ssl/certs/ca-bundle.crt
```
```
$  docker run --rm lnl7/nix:2.1.2 nix-shell -p wget --pure --keep SSL_CERT_FILE --command "wget https://curl.haxx.se/ca/cacert.pem"
these paths will be fetched (58.43 MiB download, 367.76 MiB unpacked):
# ...
--2018-10-29 22:19:56--  https://curl.haxx.se/ca/cacert.pem
Resolving curl.haxx.se (curl.haxx.se)... 151.101.2.49, 151.101.66.49, 151.101.130.49, ...
Connecting to curl.haxx.se (curl.haxx.se)|151.101.2.49|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 209309 (204K) [application/x-pem-file]
Saving to: 'cacert.pem'

     0K .......... .......... .......... .......... .......... 24% 5.20M 0s
    50K .......... .......... .......... .......... .......... 48% 8.42M 0s
   100K .......... .......... .......... .......... .......... 73% 7.32M 0s
   150K .......... .......... .......... .......... .......... 97% 9.00M 0s
   200K ....                                                  100% 8399G=0.03s

2018-10-29 22:19:56 (7.31 MB/s) - 'cacert.pem' saved [209309/209309]
```
