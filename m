From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Fri, 19 Jul 2019 07:19:41 +0000
Message-ID: <65015.c513121991@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-513121991
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had this for a while in France. This seemed to be linked to a problem in my not fully ipv6 capable router. The simplest workaround I had was to only rely on ipv4 when needed.

Something like

```bash
$ sudo ip -6 route delete default
```
makes sure that you do not use IPv6 (non permanent), which is quite sad I have to admit.
