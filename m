From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kpcli: prompt shows ".kpcli-wrapped"
Date: Tue, 20 Nov 2018 17:35:53 +0000
Message-ID: <50845.c440363161@nixpkgs.nixlore.dev>
In-Reply-To: <50845@nixpkgs.nixlore.dev>
References: <50845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50845#issuecomment-440363161
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kpcli uses wrapProgram which already sets --argv0 correctly AFAICT. Looks like this is a kpcli specific problem:

```perl
my $APP_NAME = basename($0);  $APP_NAME =~ s/\.(pl|exe)$//;
```
