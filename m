From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Mon, 18 Jan 2016 21:27:15 +0000
Message-ID: <12459.c172658597@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-172658597
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this problem. My `sendmail` works just fine:
```
$ sendmail simons@cryp.to <<EOF
> From: simons@cryp.to (Peter Simons)
> To: simons@cryp.to
> Subject: test mail
> 
> Hi!
> EOF
```
No error -- and the e-mail arrives OK.
```
$ ls -l $(type -p sendmail)
-r-x--s--x 1 nobody postdrop 12576 Jan 18 18:20 /var/setuid-wrappers/sendmail
```
