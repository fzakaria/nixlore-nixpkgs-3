From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 16:07:04 +0000
Message-ID: <17460.c237601115@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237601115
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[12:04:32]  <copumpkin> are user namespaces expected to work with a grsecurity kernel?
[12:04:43]  <strcat>    copumpkin: yes but they require CAP_SYS_ADMIN
[12:05:24]  <copumpkin> oh, so that diverges from a standard kernel
[12:06:08]  <copumpkin> what was the motivation for that? can we disable that restriction in particular?
[12:06:38]  <strcat>    there's no configuration option
[12:06:56]  <strcat>    copumpkin: unpriv user namespaces expose a HUGE amount of additional code to unpriv users
```
