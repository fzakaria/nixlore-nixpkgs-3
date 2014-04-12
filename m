From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix shell on conatiners
Date: Sat, 12 Apr 2014 10:57:38 +0000
Message-ID: <2198.c40277571@nixpkgs.nixlore.dev>
In-Reply-To: <2198@nixpkgs.nixlore.dev>
References: <2198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2198#issuecomment-40277571
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah looks like i should just set `setLoginUid=false` according to this https://bugzilla.redhat.com/show_bug.cgi?id=966807

```
Until this is fixed, a workaround is to comment out the pam_loginuid line in /etc/pam.d/login.
```

Will make a pull request.
