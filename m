From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Tue, 04 Mar 2014 21:39:40 +0000
Message-ID: <1875.c36681415@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-36681415
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, I'll just continue adding comments here otherwise this will get even more messy.

Just to clarify one of your comments, if I'm reading the `generate-config.pl` code correctly, duplicate kernel options are not ignored or throw an error. If you have, e.g.:

```
SOME_OPTION n
SOME_OPTION y
```

I think the option will be defined as "y", i.e., the later definitions override the earlier ones.
