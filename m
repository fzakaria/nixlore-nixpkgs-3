From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators.nix: broaden toINI usage
Date: Sat, 08 Sep 2018 15:32:40 +0000
Message-ID: <46303.c419651498@nixpkgs.nixlore.dev>
In-Reply-To: <46303@nixpkgs.nixlore.dev>
References: <46303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46303#issuecomment-419651498
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch doesn't really change the behavior of toINI, it just makes it possible to abuse (=override) mkSectionName to generate non-INI files.

To take the home-manager example, we have this user attribute set:
```
"IMAPAccount gmail" = {
CertificateFile = "/etc/ssl/certs/ca-certificates.crt"
Host = "imap.gmail.com"
SSLType = "IMAPS"
}
```
that thanks to this change I can serialize to the string in first post. Maybe it's confusing just for the sake of code reuse but as the change was simple I thought I would try. I can understand if you prefer to close.
