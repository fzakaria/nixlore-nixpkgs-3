From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable tp_smapi for old ThinkPads
Date: Tue, 26 Dec 2017 13:44:58 +0000
Message-ID: <33026.c353970399@nixpkgs.nixlore.dev>
In-Reply-To: <33026@nixpkgs.nixlore.dev>
References: <33026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33026#issuecomment-353970399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, as far as I can tell, the table that shows the meaning of the integer values in ```/sys/devices/virtual/dmi/id/chassis_type``` is here:

http://www.dmtf.org/sites/default/files/standards/documents/DSP0134_3.1.1.pdf

(Look for "System Enclosure or Chassis Types".)

An alternative is using dmidecode, if you have permissions:

```
$ sudo dmidecode -s chassis-type
Desktop
```
