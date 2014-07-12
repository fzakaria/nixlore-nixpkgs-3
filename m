From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] my-env: Preserve http_proxy and ftp_proxy variables
Date: Sat, 12 Jul 2014 21:10:00 +0000
Message-ID: <3257.c48824156@nixpkgs.nixlore.dev>
In-Reply-To: <3257@nixpkgs.nixlore.dev>
References: <3257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3257#issuecomment-48824156
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are few setup scripts which set:

```
export http_proxy=http://nodtd.invalid/
export ftp_proxy=http://nodtd.invalid/
```

Which I'd like to reset. 

But I've missed use case where you have the variables set before invoking `load-env-xxx`. So probably they should be saved, and reexported with old values later?
