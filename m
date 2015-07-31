From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.fonts requires a reboot
Date: Fri, 31 Jul 2015 15:08:58 +0000
Message-ID: <9027.c126720975@nixpkgs.nixlore.dev>
In-Reply-To: <9027@nixpkgs.nixlore.dev>
References: <9027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9027#issuecomment-126720975
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra as a beginner, I read
```
NOT restarting the following changed units: display-manager.service
```
as
```
Guy, I do some magic, and for that magic I require display-manager.service NOT to restart. Don't bother me on that stuff
```
Would be better:
```
Some services are not auto restarted. You can restart them manually with 'systemctl restart service'
- changed attributes <list of changed attributes> may require display-manager.service restart
- changed attributes <list of changed attributes> require postgresql.service restart
...
```
