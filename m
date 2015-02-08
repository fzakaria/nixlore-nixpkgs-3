From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sun, 08 Feb 2015 07:06:48 +0000
Message-ID: <6211.c73399890@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73399890
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, `download.jetbrains.com` does support HTTPS!

```
[alexei@nixos:~]$ curl -I https://download.jetbrains.com/idea/ideaIC-14.0.3.tar.gz | grep Location
Location: https://d1opms6zj7jotq.cloudfront.net/idea/ideaIC-14.0.3.tar.gz
[alexei@nixos:~]$ curl -I https://d1opms6zj7jotq.cloudfront.net/idea/ideaIC-14.0.3.tar.gz
HTTP/1.1 200 OK
```

In that case, https does protect the download from meddling proxies. I wouldn't imagine why a proxy would want to reincode a gzip file, but who knows!
