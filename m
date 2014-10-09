From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Provide GIT_SSL_CAINFO if missing
Date: Thu, 09 Oct 2014 15:35:18 +0000
Message-ID: <4440.c58527960@nixpkgs.nixlore.dev>
In-Reply-To: <4440@nixpkgs.nixlore.dev>
References: <4440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4440#issuecomment-58527960
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrappers are generally undesirable. Can't we just patch Git to use `SSL_CERT_FILE` in addition to `GIT_SSL_CAINFO`? I.e. change

```
set_from_env(&ssl_cainfo, "GIT_SSL_CAINFO");
```

in `http.c` to

```
if (getenv("GIT_SSL_CAINFO")
  set_from_env(&ssl_cainfo, "GIT_SSL_CAINFO");
else
  set_from_env(&ssl_cainfo, "SSL_CERT_FILE");
```
