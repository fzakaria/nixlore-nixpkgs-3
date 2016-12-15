From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Thu, 15 Dec 2016 13:34:31 +0000
Message-ID: <21150.c267328341@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267328341
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @edolstra, may I point your attention to this bit from the [RHEL documentation](https://access.redhat.com/documentation/en-US/Red_Hat_Enterprise_Linux/7/html/System-Level_Authentication_Guide/usingnscd-sssd.html):
```
SSSD is not designed to be used with the NSCD daemon. Even though SSSD does not directly conflict 
with NSCD, using both services can result in unexpected behavior, especially with how long entries are 
cached.
```

nscd's caching actually breaks the way SSSD works, which should always have precedence and does its own caching, AFAIK. From what I can collect on the net, SSSD is also meant to replace nscd, eventually.
