From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Sun, 03 Nov 2019 06:54:38 +0000
Message-ID: <72394.c549110501@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-549110501
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what mdadm_env.sh typically contains, but it is optional. (I don't need to pass extra env for into the service.)

I've been running with this config since starting to use mdadm, so I have not encountered this issue:

```
 environment.etc."mdadm.conf".text = ''
    MAILADDR root
  '';
````

One option is to let NixOS configure `/etc/mdadm.conf`. But not all systems have email sending capabilities, so it might hide the fact that notifications will not be sent (or received). Another option is to have mdmonitor.service be opt-in. I think I like that best.
