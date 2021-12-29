From: "HeinrichHartmann" <HeinrichHartmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_whois_doesn=E2=80=99t_work?=
Date: Wed, 29 Dec 2021 16:18:24 +0000
Message-ID: <28787.c1002671390@nixpkgs.nixlore.dev>
In-Reply-To: <28787@nixpkgs.nixlore.dev>
References: <28787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28787#issuecomment-1002671390
X-GitHub-Login: HeinrichHartmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this issue re-surfaced, on latest nixos. I can reproduce it as follows:
```
; docker run -it --rm nixos/nix nix-shell '<nixpkgs>' -p inetutils --run 'whois nixos.org'
...
getaddrinfo: Servname not supported for ai_socktype
# FAILED(1) after 11.305s
```
Interestingly the same command works on my debian machine, even when using exactly the same nixpkgs release/checkout. My hunch is, that this has something todo with the missing /etc/services file.

Fetchmail was failing with a similar error, but worked after providing a port for pop3 access:
```
; fetchmail -f fetchmailrc.tmp
fetchmail: getaddrinfo("wp12252871.mail.server-he.de","pop3") error: Servname not supported for ai_socktype
fetchmail: Try adding the --service option (see also FAQ item R12).
```
