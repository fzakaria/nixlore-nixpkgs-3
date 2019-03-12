From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: non-HTTPS vhosts are broken
Date: Tue, 12 Mar 2019 15:29:44 +0000
Message-ID: <57324.c472049218@nixpkgs.nixlore.dev>
In-Reply-To: <57324@nixpkgs.nixlore.dev>
References: <57324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57324#issuecomment-472049218
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the simplest way to support this would be to have a separate setting to specifically indicate whether you want http2 where `ssl = false`.

I'm not aware of any major browser that supports HTTP/2 without encryption, so for most users a listen directive without ssl but with http2 is highly undesirable. Given that consideration, having to put an extra option in each vhost when http2 is wanted without encryption does not seem unreasonable.

I would do something like

```
+ optionalString (ssl && vhost.http2) "http2 "
+ optionalString (!ssl && vhost.http2-plain) "http2 "
```
