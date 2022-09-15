From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: htpasswd from thttpd segfaults
Date: Thu, 15 Sep 2022 00:14:54 +0000
Message-ID: <27990.c1247423609@nixpkgs.nixlore.dev>
In-Reply-To: <27990@nixpkgs.nixlore.dev>
References: <27990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27990#issuecomment-1247423609
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seem like maybe this is fixed?

```
cole@slynux ~/code/nixcfg/secrets main* ⇡
❯ nix shell ~/code/nixpkgs/cmpkgs#thttpd
warning: Git tree '/home/cole/code/nixpkgs/cmpkgs' is dirty
gpg-connect-agent: connection to the agent is in restricted mode

cole@slynux ~/code/nixcfg/secrets main* ⇡
❯ htpasswd -c /tmp/foo cole
Adding password for cole.
New password:
Re-type new password:

cole@slynux ~/code/nixcfg/secrets main* ⇡
❯ echo $?
0
```
